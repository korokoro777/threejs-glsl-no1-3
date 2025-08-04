import glsl from 'vite-plugin-glsl'
export default {
    base: '/threejs-glsl-no1-3/', 
    build: {
      outDir: 'docs',
    },
    plugins: [glsl()]
}
