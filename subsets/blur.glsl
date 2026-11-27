#if defined(VERTEX)

#if __VERSION__ >= 130
#define COMPAT_VARYING out
#define COMPAT_ATTRIBUTE in
#define COMPAT_TEXTURE texture
#else
#define COMPAT_VARYING varying 
#define COMPAT_ATTRIBUTE attribute 
#define COMPAT_TEXTURE texture2D
#endif

#ifdef GL_ES
#define COMPAT_PRECISION mediump
#else
#define COMPAT_PRECISION
#endif

uniform   mat4 MVPMatrix;
COMPAT_ATTRIBUTE vec2 VertexCoord;
COMPAT_ATTRIBUTE vec2 TexCoord;
COMPAT_ATTRIBUTE vec4 COLOR;
COMPAT_VARYING   vec2 v_tex;
COMPAT_VARYING   vec4 v_col;

void main(void)                                    
{                                                  
	gl_Position = MVPMatrix * vec4(VertexCoord.xy, 0.0, 1.0);
	v_tex       = TexCoord;                           
	v_col       = COLOR;                           
}

#elif defined(FRAGMENT)
			
#if __VERSION__ >= 130
#define COMPAT_VARYING in
#define COMPAT_TEXTURE texture
#ifdef GL_ES
out mediump vec4 FragColor;
#else
out vec4 FragColor;
#endif
#else
#define COMPAT_VARYING varying
#define FragColor gl_FragColor
#define COMPAT_TEXTURE texture2D
#endif

#ifdef GL_ES
#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif
#define COMPAT_PRECISION mediump
#else
#define COMPAT_PRECISION
#endif

COMPAT_VARYING   vec4      v_col;
COMPAT_VARYING   vec2      v_tex;

uniform   sampler2D u_tex;
uniform   COMPAT_PRECISION vec2      resolution;
uniform   COMPAT_PRECISION vec2      textureSize;
uniform   COMPAT_PRECISION float     blur;

#define DIRECTIONS 8
#define RINGS 3

void main(void)
{
	float blurSize = blur;
	if (blurSize == 0.0) {
		blurSize = 3.0;
	}

	// rayon maximal en coordonnées de texture
	vec2 radius = max(blurSize - 1.0, 0.0) / textureSize;

	vec4 sum = COMPAT_TEXTURE(u_tex, v_tex);
	float total = 1.0;

	for (int r = 1; r <= RINGS; r++) {
		float dist = float(r) / float(RINGS);
		for (int i = 0; i < DIRECTIONS; i++) {
			float a = float(i) * 6.2831853 / float(DIRECTIONS);
			vec2 offset = vec2(cos(a), sin(a)) * dist;
			sum += COMPAT_TEXTURE(u_tex, v_tex + offset * radius);
			total += 1.0;
		}
	}

	FragColor = (sum / total) * v_col;
}
#endif
