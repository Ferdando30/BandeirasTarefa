using UnityEngine;

[RequireComponent(typeof(MeshFilter))]
public class FlagMesh : MonoBehaviour
{
    public int horizontalSegments = 30;
    public int verticalSegments = 20;

    void Start()
    {
        Mesh mesh = new Mesh();
        mesh.name = "Flag Mesh";

        Vector3[] vertices = new Vector3[
            (horizontalSegments + 1) * (verticalSegments + 1)
        ];

        Vector2[] uvs = new Vector2[vertices.Length];
        int[] triangles = new int[
            horizontalSegments * verticalSegments * 6
        ];

        int index = 0;

        for (int y = 0; y <= verticalSegments; y++)
        {
            for (int x = 0; x <= horizontalSegments; x++)
            {
                float u = (float)x / horizontalSegments;
                float v = (float)y / verticalSegments;

                int vertexIndex = y * (horizontalSegments + 1) + x;

                vertices[vertexIndex] = new Vector3(u, v, 0);
                uvs[vertexIndex] = new Vector2(u, v);
            }
        }

        for (int y = 0; y < verticalSegments; y++)
        {
            for (int x = 0; x < horizontalSegments; x++)
            {
                int bottomLeft = y * (horizontalSegments + 1) + x;
                int bottomRight = bottomLeft + 1;
                int topLeft = bottomLeft + horizontalSegments + 1;
                int topRight = topLeft + 1;

                triangles[index++] = bottomLeft;
                triangles[index++] = topLeft;
                triangles[index++] = bottomRight;

                triangles[index++] = bottomRight;
                triangles[index++] = topLeft;
                triangles[index++] = topRight;
            }
        }

        mesh.vertices = vertices;
        mesh.uv = uvs;
        mesh.triangles = triangles;
        mesh.RecalculateNormals();
        mesh.RecalculateBounds();

        GetComponent<MeshFilter>().mesh = mesh;
    }
}
