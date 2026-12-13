Shader "Custom/FlagFast"
{
    Properties
    {
        _Color ("Flag Color", Color) = (0, 0.3, 1, 1)
        _Amplitude ("Amplitude", Float) = 0.35
        _Frequency ("Frequency", Float) = 8
        _Speed ("Speed", Float) = 3
    }

    SubShader
    {
        Tags
        {
            "RenderPipeline" = "UniversalPipeline"
            "RenderType" = "Opaque"
            "Queue" = "Geometry"
        }

        Pass
        {
            Cull Off
            ZWrite On

            HLSLPROGRAM

            #pragma vertex vert
            #pragma fragment frag

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
                float4 _Color;
                float _Amplitude;
                float _Frequency;
                float _Speed;
            CBUFFER_END

            struct Attributes
            {
                float4 positionOS : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct Varyings
            {
                float4 positionHCS : SV_POSITION;
            };

            Varyings vert(Attributes IN)
            {
                Varyings OUT;

                float3 position = IN.positionOS.xyz;

                float wave1 = sin(
                    position.x * _Frequency -
                    _Time.y * _Speed
                );

                float wave2 = cos(
                    position.x * (_Frequency * 1.7) -
                    _Time.y * (_Speed * 1.3)
                );

                float displacement =
                    (wave1 * 0.7 + wave2 * 0.3)
                    * _Amplitude
                    * IN.uv.x;

                position.z += displacement;

                OUT.positionHCS = TransformObjectToHClip(position);

                return OUT;
            }

            half4 frag(Varyings IN) : SV_Target
            {
                return _Color;
            }

            ENDHLSL
        }
    }
}
