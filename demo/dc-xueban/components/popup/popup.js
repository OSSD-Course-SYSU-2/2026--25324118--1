Component({
  data: {
    show: false
  },

  methods: {
    show: function () {
      this.setData({ show: true })
    },

    hide: function () {
      this.setData({ show: false })
    }
  }
})