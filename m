Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829187;
	b=UruMw1FVT1TKz8mvAIJw6ZvrB3gYGQaWuNObRtapTI4ZxK/MgiN/lCNBZ9VO7FdmuDi5
	 yw9prSZ9JkdAQqe3k04bdO+dokQq2Zoz1BP48DN9b/B/NFw31mrQ2oAC65L+DX9copb0r
	 rpTADn9AYn/mworbRbxBcUj5Yr77A2Lip3bWu5JENM7HeNqszpohHX/XXlQZb+NfAS/FA
	 RFiRxp1mdr7OtR0LeoqFO9nIIE0qO2xaHXt6dSibZ6PMzS8Dz6xl6qkGeLVyNzwYD68J3
	 ZwY3PrKo091rFFEJU+NUJkL1pb8qfeR1n6TKq8YAznrR5D97DnU5XFFVOmykZ6tBw9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829187;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=KjnHIcWxbDb0FhBCYAufkeeoPuHxBJ0natDjwtyXz3s=;
	b=VyWuQq8bUNHbA1Ts2Y196Pny1tAEnvI/hLRFS4P/5QkOVGKSLtgC9mmGRo4EsHXDCjP/
	 1TNDJQLT8+/TDd1ZCp+5UKJE1hXsAK7APYfKZ78HiN545v2QjJ6BeKIXVlpxWnVZ9cJ6H
	 NEK33lT9jF/a/xgZK82e/6vWiRlP9tebyZeDNSc5wmyY4RpSD21HA2/qoRqPX6P/EXbLS
	 nX3NbQ5i8zI/bUaP3WRmvGV50gPxJ9uBkWYCToaKh8162FGG1V36k9ktVoiTr46U3Mj5j
	 q5QYe4Xm/xHCulEE907KcNXUwcLuYTmdp20GBHVBs7/8hh2unu3x28dxWiAAFQI5pog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48A0606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 04:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A48A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADX_EULsihrlXaBAA--.1277S15;
	Mon, 21 Dec 2026 12:59:35 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: horia.geanta@nxp.com, linux-crypto@vger.kernel.org
Cc: pankaj.gupta@nxp.com, sahil.malhotra@nxp.com
Subject:
 [PATCH] crypto: caam/qi - use acquire/release ordering for ctx->drv_ctx[type]
Date: Mon, 21 Dec 2026 04:58:51 -0000
Message-ID: <179782913186.3824460.109159275563005244@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowADX_EULsihrlXaBAA--.1277S15
X-Coremail-Antispam: 1UD129KBjvJXoWxWr13CF17Aw1fXr48urykKrg_yoWrAF4rpr
	15Xr4Yk34vv3ykJFyUtr4xurySy3W3ArW3Xr1rX345Jw45XF1rC39rGFZrAFZ7Jr18Aa4U
	WFWDA3yFkw18AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4l
	Yx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02
	Avz4vE14v_Gryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
	x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r
	1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF
	7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
	WxJVW8Jr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7I
	UYVyIUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

`get_drv_ctx()` in `drivers/crypto/caam/caamalg_qi.c` uses double-checked locking to lazily initialize `ctx->drv_ctx[type]` and publish it via a plain pointer store (`ctx->drv_ctx[type] = drv_ctx;`) while fast-path callers read `ctx->drv_ctx[type]` outside `ctx->lock` without `smp_load_acquire()` or `READ_ONCE()`. On AArch64 and RISC-V, initialization stores in `caam_drv_ctx_init()` and `drv_ctx->op_type = type` can reorder after `ctx->drv_ctx[type]` becomes visible.

Affected code:
Commit: `c7e6e95444f8ce006354c276220cbcf1948d086a` (unchanged at upstream HEAD `1e61db4fe7c354e8414e0ea90424301678ab0d41`)  
File: `drivers/crypto/caam/caamalg_qi.c:836-872`

```c
static struct caam_drv_ctx *get_drv_ctx(struct caam_ctx *ctx,
					enum optype type)
{
	struct caam_drv_ctx *drv_ctx = ctx->drv_ctx[type];
	u32 *desc;

	if (unlikely(!drv_ctx)) {
		spin_lock(&ctx->lock);

		/* Read again to check if some other core init drv_ctx */
		drv_ctx = ctx->drv_ctx[type];
		if (!drv_ctx) {
			int cpu;

			if (type == ENCRYPT)
				desc = ctx->sh_desc_enc;
			else /* (type == DECRYPT) */
				desc = ctx->sh_desc_dec;

			cpu = smp_processor_id();
			drv_ctx = caam_drv_ctx_init(ctx->qidev, &cpu, desc);
			if (!IS_ERR(drv_ctx))
				drv_ctx->op_type = type;

			ctx->drv_ctx[type] = drv_ctx;
		}

		spin_unlock(&ctx->lock);
	}

	return drv_ctx;
}
```

Impact:
On AArch64 and RISC-V SMP SoCs using NXP CAAM QI crypto (note NXP Layerscape ARM64 SoCs use `caamalg_qi`), concurrent crypto requests on the fast path can observe a non-NULL `ctx->drv_ctx[type]` before `caam_drv_ctx_init()` writes and `drv_ctx->op_type = type` are visible, leading to uninitialized `caam_drv_ctx` fields (e.g., `op_type`, descriptor/FQ state) when queued to hardware (`aead_edesc_alloc` / `skcipher_edesc_alloc`). Plain unlocked reads/writes on `ctx->drv_ctx[type]` are also KCSAN data races.

Verification:
- `herd7` 7.58 (`aarch64.cat` and `riscv.cat`, `repro_aa64.litmus` and `repro_rv64.litmus`):
  - Before (plain pointer store without release, even with consumer address dependency): `Sometimes 1 2` on both AArch64 and RISC-V (reader sees non-NULL `drv_ctx` with stale `op_type=0`).
  - After (`smp_store_release` + `smp_load_acquire`): `Never 0 2` on both AArch64 and RISC-V.
- Cross-compiled the extracted `get_drv_ctx` pattern with `aarch64-linux-gnu-gcc 13.3.0 -O2 -S` and `riscv64-linux-gnu-gcc 13.3.0 -O2 -S`:
  - Before: AA64 emits `ldr` / `str`; RV64 emits `ld` / `sd` with no fences.
  - After (`smp_load_acquire` / `smp_store_release` lowering): AA64 emits `ldar` / `stlr`; RV64 emits `ld; fence r,rw` and `fence rw,w; sd`.
- Full Linux kernel build and NXP CAAM hardware tests were not run; `git apply --check` passes cleanly on commit `c7e6e95444`.

Fix:
In `get_drv_ctx()` (`drivers/crypto/caam/caamalg_qi.c`), load `ctx->drv_ctx[type]` on the fast path with `smp_load_acquire(&ctx->drv_ctx[type])` and publish it under `ctx->lock` with `smp_store_release(&ctx->drv_ctx[type], drv_ctx)`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
--- a/drivers/crypto/caam/caamalg_qi.c
+++ b/drivers/crypto/caam/caamalg_qi.c
@@ -841,7 +841,7 @@
 	 * known at compile time. Invalid arguments are not expected and
 	 * thus no checks are made.
 	 */
-	struct caam_drv_ctx *drv_ctx = ctx->drv_ctx[type];
+	struct caam_drv_ctx *drv_ctx = smp_load_acquire(&ctx->drv_ctx[type]);
 	u32 *desc;
 
 	if (unlikely(!drv_ctx)) {
@@ -862,7 +862,7 @@
 			if (!IS_ERR(drv_ctx))
 				drv_ctx->op_type = type;
 
-			ctx->drv_ctx[type] = drv_ctx;
+			smp_store_release(&ctx->drv_ctx[type], drv_ctx);
 		}
 
 		spin_unlock(&ctx->lock);

--- repro_aa64.litmus ---
AArch64 Ptr-DCLP-Bug
{ 0:X1=obj; 0:X3=ptr; 1:X1=ptr; 1:X3=obj; }
 P0          | P1              ;
 MOV W0,#1   | LDR X0,[X1]     ;
 STR W0,[X1] | EOR X2,X0,X0    ;
 MOV X2,X1   | CBZ X0,L1       ;
 STR X2,[X3] | LDR W4,[X3,X2]  ;
             | L1:             ;
exists (1:X0=obj /\ 1:X4=0)

--- repro_rv64.litmus ---
RISCV Ptr-DCLP-Bug
{ 0:x6=obj; 0:x8=ptr; 1:x6=ptr; 1:x8=obj; }
 P0          | P1              ;
 li x5,1     | ld x5,0(x6)     ;
 sw x5,0(x6) | beq x5,x0,L1    ;
 sd x6,0(x8) | lw x7,0(x5)     ;
             | L1:             ;
exists (1:x5=obj /\ 1:x7=0)

