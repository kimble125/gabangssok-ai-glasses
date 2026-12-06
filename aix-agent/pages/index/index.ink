<script type="application/json" def>
{
  "navigationBarTitleText": "Gabangssok · Mama",
  "description": "Packing mission card: Mama reads the school notice and guides the child one quest at a time. Tap to go to the next step."
}
</script>

<script setup>
const STEPS = [
  { title: "Hi, it's Mama!", l1: "Show me the school notice", l2: "Tap to read", say: "Let's pack for tomorrow together." },
  { title: "Mission 0/6", l1: "Snack: only 1", l2: "No soda", say: "Six things to pack, just one snack, and no soda!" },
  { title: "Found 6/6", l1: "Snack: 2 seen, only 1", l2: "One stays home", say: "Wow! But the notice says only one snack. Which one stays home?" },
  { title: "Found 5/6", l1: "Find: lunchbox", l2: "Not visible: check by hand", say: "One snack, perfect! Next quest: can you find the lunchbox?" },
  { title: "6/6 All packed ★", l1: "Snack 1 · No soda ✓", l2: "Tip: rain tomorrow? umbrella", say: "All packed! You packed it all by yourself. Mama is so proud of you!" }
];

export default {
  data: { i: 0, step: STEPS[0], total: STEPS.length },
  next() {
    const i = (this.data.i + 1) % STEPS.length;
    this.setData({ i, step: STEPS[i] });
  }
};
</script>

<page>
  <view class="container" bindtap="next">
    <view class="card">
      <text class="eyebrow">Mama · Gabangssok</text>
      <text class="title">{{ step.title }}</text>
      <text class="line">{{ step.l1 }}</text>
      <text class="line">{{ step.l2 }}</text>
      <text class="say">"{{ step.say }}"</text>
      <text class="hint">Tap for next · {{ i + 1 }}/{{ total }}</text>
    </view>
  </view>
</page>

<style>
.container { display: flex; justify-content: center; align-items: center; width: 100%; min-height: 100vh; padding: 12px; box-sizing: border-box; background: #000; }
.card { display: flex; flex-direction: column; width: 449px; padding: 16px; box-sizing: border-box; border-radius: 18px; border: 2px solid #39ff6a; background: #001a08; }
.eyebrow { font-size: 12px; line-height: 16px; color: #8dffaa; }
.title { margin-top: 6px; font-size: 30px; line-height: 36px; font-weight: 700; color: #39ff6a; }
.line { margin-top: 6px; font-size: 22px; line-height: 28px; color: #39ff6a; }
.say { margin-top: 10px; font-size: 15px; line-height: 20px; color: #c8ffd6; }
.hint { margin-top: 10px; font-size: 11px; line-height: 14px; color: #6fcf88; }
</style>
