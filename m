Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831017;
	b=MDKOTBSTCzJYm6NnLrLetwF6AY6uw9f+itr79ZSNVLEoGr7TR1SFJxPWtvK594xewl22
	 I27ryqUvUP9q/EV1NFPalvkzlr3tsGnwt/EuAH/DzBhTPxFIOnPJGK9mqMBCjrVqpKDiN
	 1eTUczw/AtYAXdA4qvdPRIfDVR+ym199THZkDjDVKjtkcqIXOFFxQ/6t3AXwNvl2AeQGM
	 vHHsIxzMlJ+EQFUXqYr2l3asRo7ePlyWHNJd3CxaZpGl95YjH26+5BqWCpk48ZjuE5rZG
	 8bjCflERdhpUKOpAdxIG9dC/tyt9OmtIKy5lmps+Cit1EmwSPUXu5epH9NnjjQM36gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zmLllqJ+pl6nGz4JPrQLMzmaprxPFgIJ/OjSBh1Xv8g=;
	b=Yc9A00x1S8m4uMlY8NrbZeZ6+jAsvGUd0IvGGzDy/kwT5cC7NSTYOs8iJYbf4NuY/UAW
	 UrSrc0gG+FweK2SbP4JaNPXe9vg+dGvrLvNg21zAgl+hY9Ln9mT2RkotwiXYR3d+rh1Lp
	 U42MEtnu/SpM+KQK1NL2aVwXozKcXlhPfyZl3Bxfisx7zY5bUMYcMwYfT780UkzbhUNjT
	 RWzHfZBbCDyJdFy08+MIcRQ8BvgYVJXr3yg2b47/DcrVE87sER7+n/z+VY0/WYmJi/on7
	 bvOmOd9Pn9gQSN6mVBXPzZxE2BfzEHHqWXrzbGwVRkY4BsJ0cks/UJb/66gjfTwSM3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHTt2xJd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14259606A335
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 05:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHTt2xJd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B779F1F000DA;
	Mon, 21 Dec 2026 05:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831016;
	bh=zmLllqJ+pl6nGz4JPrQLMzmaprxPFgIJ/OjSBh1Xv8g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FHTt2xJdJUxZQK2mGdH+hahq2dxSgdo7WdmhI5VBP2CCnCqOBHgMZVwDIBLU/lzfc
	 8T3lt5uGibSLvvbiydKqEoY2Nn/dcFvlwnu88v2ONZts5m6kPEPneWO1tQXMJGQt0j
	 o6fJMizvHI57mMy8eNmdAigx4v9aNnoHnNca5l+T4Ri2NKpDKrhpDxBWBXmc4pnIAt
	 QL71Br871d7ar7Hn70R8LJxbkfUVE88doxPryHZrg9namWeeDrC/HKyuZcFCmjo27J
	 YYXWxZ1trt0sYkjIr6/n2S5mge/ODds2E6zGHmGNMaMQi0dASDAKpKggR6WbvCGcLE
	 u42w2sUSyI9Ng==
Message-ID: <sashiko-outbox-280953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: caam/qi - use acquire/release ordering for
 ctx->drv_ctx[type]
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyang <wangyang25@otcaix.iscas.ac.cn>, horia.geanta@nxp.com, linux-crypto@vger.kernel.org
Cc: pankaj.gupta@nxp.com, sahil.malhotra@nxp.com
In-Reply-To: <179782913186.3824460.109159275563005244@otcaix.iscas.ac.cn>
References: <179782913186.3824460.109159275563005244@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 05:30:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: caam/qi: missing Fixes trailer for get_drv_ctx() race
  fix
--

commit 15ca0bdb2b3bae8061e7a11be3414f1607e69613
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

> crypto: caam/qi - use acquire/release ordering for ctx->drv_ctx[type]
>
> `get_drv_ctx()` in `drivers/crypto/caam/caamalg_qi.c` uses double-checked=
 locking to lazily initialize `ctx->drv_ctx[type]` and publish it via a pla=
in pointer store (`ctx->drv_ctx[type] =3D drv_ctx;`) while fast-path caller=
s read `ctx->drv_ctx[type]` outside `ctx->lock` without `smp_load_acquire()=
` or `READ_ONCE()`. On AArch64 and RISC-V, initialization stores in `caam_d=
rv_ctx_init()` and `drv_ctx->op_type =3D type` can reorder after `ctx->drv_=
ctx[type]` becomes visible.
>
> Affected code:
> Commit: `c7e6e95444f8ce006354c276220cbcf1948d086a` (unchanged at upstream=
 HEAD `1e61db4fe7c354e8414e0ea90424301678ab0d41`)
> File: `drivers/crypto/caam/caamalg_qi.c:836-872`
>
> ```c
> static struct caam_drv_ctx *get_drv_ctx(struct caam_ctx *ctx,
>                                         enum optype type)
> {
>         struct caam_drv_ctx *drv_ctx =3D ctx->drv_ctx[type];
>         u32 *desc;
>
>         if (unlikely(!drv_ctx)) {
>                 spin_lock(&ctx->lock);
>
>                 /* Read again to check if some other core init drv_ctx */
>                 drv_ctx =3D ctx->drv_ctx[type];
>                 if (!drv_ctx) {
>                         int cpu;
>
>                         if (type =3D=3D ENCRYPT)
>                                 desc =3D ctx->sh_desc_enc;
>                         else /* (type =3D=3D DECRYPT) */
>                                 desc =3D ctx->sh_desc_dec;
>
>                         cpu =3D smp_processor_id();
>                         drv_ctx =3D caam_drv_ctx_init(ctx->qidev, &cpu, d=
esc);
>                         if (!IS_ERR(drv_ctx))
>                                 drv_ctx->op_type =3D type;
>
>                         ctx->drv_ctx[type] =3D drv_ctx;
>                 }
>
>                 spin_unlock(&ctx->lock);
>         }
>
>         return drv_ctx;
> }
> ```
>
> Impact:
> On AArch64 and RISC-V SMP SoCs using NXP CAAM QI crypto (note NXP Layersc=
ape ARM64 SoCs use `caamalg_qi`), concurrent crypto requests on the fast pa=
th can observe a non-NULL `ctx->drv_ctx[type]` before `caam_drv_ctx_init()`=
 writes and `drv_ctx->op_type =3D type` are visible, leading to uninitializ=
ed `caam_drv_ctx` fields (e.g., `op_type`, descriptor/FQ state) when queued=
 to hardware (`aead_edesc_alloc` / `skcipher_edesc_alloc`). Plain unlocked =
reads/writes on `ctx->drv_ctx[type]` are also KCSAN data races.
>
> Verification:
> - `herd7` 7.58 (`aarch64.cat` and `riscv.cat`, `repro_aa64.litmus` and `r=
epro_rv64.litmus`):
>   - Before (plain pointer store without release, even with consumer addre=
ss dependency): `Sometimes 1 2` on both AArch64 and RISC-V (reader sees non=
-NULL `drv_ctx` with stale `op_type=3D0`).
>   - After (`smp_store_release` + `smp_load_acquire`): `Never 0 2` on both=
 AArch64 and RISC-V.
> - Cross-compiled the extracted `get_drv_ctx` pattern with `aarch64-linux-=
gnu-gcc 13.3.0 -O2 -S` and `riscv64-linux-gnu-gcc 13.3.0 -O2 -S`:
>   - Before: AA64 emits `ldr` / `str`; RV64 emits `ld` / `sd` with no fenc=
es.
>   - After (`smp_load_acquire` / `smp_store_release` lowering): AA64 emits=
 `ldar` / `stlr`; RV64 emits `ld; fence r,rw` and `fence rw,w; sd`.
> - Full Linux kernel build and NXP CAAM hardware tests were not run; `git =
apply --check` passes cleanly on commit `c7e6e95444`.
>
> Fix:
> In `get_drv_ctx()` (`drivers/crypto/caam/caamalg_qi.c`), load `ctx->drv_c=
tx[type]` on the fast path with `smp_load_acquire(&ctx->drv_ctx[type])` and=
 publish it under `ctx->lock` with `smp_store_release(&ctx->drv_ctx[type], =
drv_ctx)`.
>
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This fixes a concurrency bug in get_drv_ctx() originally introduced when
caamalg_qi.c was added.  Should this include:

  Fixes: b189817cf789 ("crypto: caam/qi - add ablkcipher and authenc algori=
thms")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782913186.382446=
0.109159275563005244@otcaix.iscas.ac.cn?part=3D1
