Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491386;
	b=KI44LJIwRmv0TBQP4UfSzDn5yCmAne+gzGOYW3p637qjcLDmTy+2s0xroeS04llglsMO
	 DAjKAqb08G0T7nhDVwpM9ZBXQOenWOH32iHexUXqHn6DXjxQu//Yu21hfdDSxKKvnsP/z
	 acXtRj6bD+IF716TxIaGramF9tTBErd9e9MaFKbEKk45fNYjIdbVtv3HrCP+cULo/mv/x
	 gdwPbgmqNbbI0tHDq+iwmFZq9agW/ihqQauTLo4Hq9tZh4HoxBmrjCvqZCRKjHUS0XlXa
	 naxJiS05q+tQKg1uSlBV8IULIX3ltV6VJL/fYJ9M8oZDIKUAIhIs7E0OjwzQN5qgyEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491386;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3PRBI29mvgCwiiwAMLHhxX3S0XXxGCMHbAFR/XB31TA=;
	b=NR14RxCj/RPRWb34OBn8j7QLiwpgBhgTWt3cFvBHmigXvfudUn+499rf/LI+Czoqirco
	 4S1bVVMeD464Z9Qv2BadQXUTB328yNVcO17bePSDMkP/64RxpQLxQFTykS6yYxhGqfjps
	 6i77giLw7iWDKEm+8scjPH5xEgCHdqYLqFM+pgTPjD9YiXD35wUmfhvtV1FgYSwZcagp4
	 WBBEduk6juZ9qz3sOMIiTDQ953fcWI9JUDXtPnoaUMk5g5SxPc7AqfFJKw/qwov538wuH
	 sZ9Fclm2L50tw5EQ3x0o/M5eEJNKgo8IMhP/Ce6xoPkS4aS+qk2YspFh0LGAysa0ptw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SclPsxU6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809F9606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 20:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SclPsxU6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFF771F000DA;
	Mon, 28 Dec 2026 20:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491386;
	bh=3PRBI29mvgCwiiwAMLHhxX3S0XXxGCMHbAFR/XB31TA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SclPsxU6TyJEkQ0utGs1Fsy28shOtl0PG0BWGzyD7y3XHCoNXwyJ+mLK1aHnhAcWU
	 eEMTa+zEauwY8AR0fz45R1kJs7qK/T0eAAHyKa7WvfQdURBbpma99m3o4VRgN6HYfg
	 sGM/vuiypPx69u44PKpXMX8r1wonEgkWd7zH+y5YDg1MBxdnAxia88jWG3sJE1us++
	 p8QfCvE9Q3efqZLXYh49BM/812H1C7LO+HUVVbfouKAkvaiygGns/ah0/HwkoryNhl
	 7sVIYZCu8dU3QB88QDGkFUetMZirLOv5lpjCP5uACSTSTUmYUNsXaQmMngMyaGk021
	 jKX2ieEkrsujw==
Message-ID: <sashiko-outbox-290862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] lib/crypto: curve25519: Hide remaining secret masks
 from compilers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arash Razban" <arash.razban68@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>
Cc: Jason@zx2c4.com, ardb@kernel.org, linux-crypto@vger.kernel.org
In-Reply-To: <6b32cb8d.877f6ce7.27b06c.6c17@mx.google.com>
References: <6b32cb8d.877f6ce7.27b06c.6c17@mx.google.com>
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
Date: Mon, 28 Dec 2026 20:56:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lib/crypto: missing Fixes trailer for Curve25519 constant-time
  bug fix
--

commit f87027429834e03ee183a2dcb708932b0435bef6
Author: Arash Razban <arash.razban68@gmail.com>

> lib/crypto: curve25519: Hide remaining secret masks from compilers
>
> Two more places in the generic X25519 code can get conditional branches
> that depend on the result of the scalar multiplication.  This happens
> when the compiler sees that a mask is either 0 or all ones, and has no
> conditional move instruction to use.
>
> cmovznz32() in curve25519-fiat32.c turns the borrow of the last
> subtraction in fe_freeze() into a mask.  GCC 16.2.0 compiles it to
> branches on riscv32, 32-bit powerpc, big-endian ppc64 and s390x with
> -march=3Dz10.  On riscv32 there are 2 branches at -O2 and 3 at -Os.  This
> is one of them at -O2, with one unrelated instruction left out:
>
>         srli    t2,a6,0x1f
>         li      t4,0
>         beqz    t2,1f
>         lui     t4,0x2000
>         addi    t4,t4,-1
> 1:
>
> format_fcontract_trim() in curve25519-hacl64.c combines five masks from
> u64_gte_mask() and u64_eq_mask().  Clang 21.1.8 and 23.1.8 compile them
> to 3 branches on s390x with -march=3Dz10.
>
> Both places belong to the last reduction modulo p =3D 2^255 - 19.  For a
> random result, the chance that one of these branches changes direction
> is below 2^-46, so they go the same way for practically every key.
>
> Use OPTIMIZER_HIDE_VAR() on the masks in cmovznz32(), u64_eq_mask() and
> u64_gte_mask().  Hiding only the combined mask in
> format_fcontract_trim() is not enough.  The compiler then still knows
> that each of the five masks is either 0 or all ones, and compiles the
> ANDs between them to the same 3 branches.
>
> lib/crypto/x86/curve25519.h has copies of the two functions, eq_mask()
> and gte_mask(), which store_felem() uses in the same way.  None of the
> compilers tested creates branches there, but nothing prevents it.  Hide
> their return values as well.
>
> With this change, no conditional branch in the three files depends on
> the scalar or the point in any build tested: riscv32, riscv64, arm64,
> x86_64 and s390x (z10), with GCC 13.4.0, 14.2.0, 15.2.0 and 16.2.0 and
> Clang 21.1.8 and 23.1.8.  An emulator tracked all values derived from
> them.  On powerpc only the machine code was inspected, and the branches
> are gone there too.  The curve25519 KUnit tests pass in QEMU on riscv32,
> riscv64, x86_64 (generic and BMI2/ADX code) and s390x.
>
> Suggested-by: Eric Biggers <ebiggers@kernel.org>
> Signed-off-by: Arash Razban <arash.razban68@gmail.com>

[Severity: Low]
This fixes compiler-generated secret-dependent branches in cmovznz32(),
u64_eq_mask(), and u64_gte_mask().  Should it include a Fixes tag?

Fixes: 0ed42a6f431e ("crypto: curve25519 - generic C library implementation=
s")

If the precautionary change to eq_mask() and gte_mask() in
lib/crypto/x86/curve25519.h is also tracked, those helpers were introduced
by 07b586fe0662 ("crypto: x86/curve25519 - replace with formally verified
implementation").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6b32cb8d.877f6ce7.2=
7b06c.6c17@mx.google.com?part=3D1
