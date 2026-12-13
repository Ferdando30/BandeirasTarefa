Shader "Custom/FlagDiagonal"
{
    Properties
    {
        _Color ("Flag Color", Color) = (1, 0.7, 0, 1)
        _Amplitude ("Amplitude", Float) = 0.3
        _Frequency ("Frequency", Float) = 6
        _Speed ("Speed", Float) = 2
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

                float wave = sin(
                    (position.x + position.y * 0.7)
                    * _Frequency -
                    _Time.y * _Speed
                );

                float secondaryWave = cos(
                    (position.x * 2.0 - position.y)
                    * _Frequency * 0.5 +
                    _Time.y * _Speed
                );

                float displacement =
                    (wave * 0.65 + secondaryWave * 0.35)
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
