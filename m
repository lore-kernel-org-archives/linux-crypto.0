Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482361;
	b=TBfydGRv2dZyhOGtS0IYurYEk1iyt03DGtcvtkTtIac7yc6ilp5+ZpUPv2/qPWK4QscR
	 3FkkTzx36dReguBRxctQxYB4W9Nadzsv975qTGS39ltCplLb7tiTcHN7wVWZwLwzsfMw4
	 kByaiLdBDnbe5CktXr9vb7FpHEw4SZwbo2ry+K0/zKv9yi3/j53zK0RDzG6UBfzIO1rPm
	 mwxZOGp5CG4ssrajCDPBbPz14bKKcmi4pZ6qc5Gtc8vnlTMxi0NSpaZMpODRIC8qvrkHt
	 0KxbIXrGqhnfizo+PBbClBMR/idQ7PW6DX65MZupxpHUqrEJrOEnokrWqULAYWDRMsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482361;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IA3zLBBjg2mcpU3j32xpk5278nuN2qVMOLA5UU4j7WQ=;
	b=Xp+5D7rllkJFn64tei1WpJQ02rf7QMOgxHpkEYn45z5F4cVs6qeNQfgUbsXhp0dOkN+A
	 IV/0Fc8x+7jUh+gQccLzI6FNKI6swfo9wxKpafkgdoJS+zXtyv7DyUym9FGTFBFf8aePe
	 D6XLnKxelXVQR7y843E001VfD04MPBalENHTSEa8jm5VQgKTy/Y42DPXOuvjVoVxF6U7F
	 WjDToy+d4bZV1iC5MQYVOrhvbzeibMff0HjHFXadqWR3LDmrCf7zvE+dRsuEjq3oQrFRu
	 ftjZO6884I7O2U+k0SG4FN0UZ6JTCgGh7UHWUJ+rqYmNQ4RtHVlW4Pm5mGNPnW0ldXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVUMVryR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B365B606A31F;
	Mon, 28 Dec 2026 18:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVUMVryR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 233F91F000DA;
	Mon, 28 Dec 2026 18:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482361;
	bh=IA3zLBBjg2mcpU3j32xpk5278nuN2qVMOLA5UU4j7WQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jVUMVryRjM932TYE71ngV+3uS8bnlIZQy4Urwol6zwf/Bx5PiZ+HHUpL4OBCFTmAP
	 oHT8RhwPX5U0UEKoNk7xa3gR7Ka0ouZgPuJFFJGLmdqgE4EGYeTI7QN8i21R36TlB4
	 2661RlYQ+I4sIyLzudGa191JvlJRVTr89Eg0XilC0RS+M6IqBuPycQTFc31LJcojzy
	 bvPxiJv3Umb+sA4qd0xr43ye6S+a0mPgUD1KxWunjzG25SnvHo5eilOPCuYuyWjsLY
	 am7vNtcintI7B4jttjEjwfpEDnxDKLTqZJ/7Mehy0DCGCU1ky2MbjHQ6IyyamxRxwV
	 34medQvSr0Phw==
Date: Mon, 28 Dec 2026 10:25:59 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Arash Razban <arash.razban68@gmail.com>
Cc: Jason@zx2c4.com, ardb@kernel.org, linux-crypto@vger.kernel.org,
	linux-riscv@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH RESEND] lib/crypto: curve25519: Hide the swap mask from
 compilers
Message-ID: <20261228182559.GE2550@sol>
References: <20261228142707.1709-1-arash.razban68@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228142707.1709-1-arash.razban68@gmail.com>

On Mon, Dec 28, 2026 at 03:27:07PM +0100, Arash Razban wrote:
> When GCC 14 or later has no conditional move instruction to use, it
> compiles the conditional swap in the generic X25519 code to branches
> that depend on the private key, so the run time depends on the key too.
> WireGuard uses this code on riscv64 when a private key is set and in
> every handshake.
> 
> point_swap_conditional() in curve25519-hacl64.c and fe_cswap() in
> curve25519-fiat32.c compute a mask from one bit of the scalar,
> mask = 0 - bit, and swap with a ^= (a ^ b) & mask.  GCC 14 extended the
> simplification "X & -Y -> X * Y", for Y in {0, 1}, to unsigned types
> (GCC r14-1654-g7ceed7e3e29c).  An older rule then turns
> A ^ ((A ^ B) * Y) into Y ? B : A.
> 
> On riscv64 (v7.4 defconfig with WireGuard), ladder_cmult() has 29
> conditional branches with GCC 14.2.0 and 15.2.0, and 26 of them depend
> on the scalar.  With GCC 13.4.0 it has 3, and none depends on the
> scalar.  This was found by comparing builds with different compilers and
> the number of instructions that they execute in QEMU for different
> scalars.
> 
> The effect on time was measured on a 64-bit Rocket core in an FPGA,
> without an operating system.  Built with GCC 15.2.0,
> curve25519_generic() takes between 7394702 and 7396781 cycles, depending
> on the scalar.  Built with GCC 13.4.0, it always takes 7494797 cycles.
> No key recovery was attempted.
> 
> With GCC 14.2.0, fe_cswap() has the same problem on riscv32, 32-bit
> powerpc and big-endian ppc64.  This was only checked in the machine
> code.
> 
> Use OPTIMIZER_HIDE_VAR(), so that the compiler cannot see that the mask
> is either 0 or all ones.  Commit d1c7fb53ac6d ("lib/crypto: poly1305:
> Hide the mask value from compilers") did the same for Poly1305 as a
> precaution.  With this change no conditional branch depends on the
> scalar any more, and the measurement with GCC 15.2.0 gives 7362729
> cycles for every scalar.  The curve25519 KUnit tests pass on riscv64 and
> riscv32 in QEMU (GCC 14.2.0).
> 
> An AI assistant (Claude) helped to find and analyze this problem, and
> with the test programs and this patch.
> 
> Fixes: 0ed42a6f431e ("crypto: curve25519 - generic C library implementations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arash Razban <arash.razban68@gmail.com>
> ---
>  lib/crypto/curve25519-fiat32.c | 1 +
>  lib/crypto/curve25519-hacl64.c | 2 ++
>  2 files changed, 3 insertions(+)

Applied to libcrypto-fixes.  Thanks.

Did you also consider the other secret-dependent masks in the same
files?

  * lib/crypto/curve25519-fiat32.c:102-106: cmovznz32() computes t =
    -!!t; and (t&nz) | ((~t)&z) on the borrow bit x48 in fe_freeze().

  * lib/crypto/curve25519-hacl64.c:694-716: format_fcontract_trim()
    builds mask from u64_gte_mask() and u64_eq_mask(), each returning
    bit - 1.

- Eric
