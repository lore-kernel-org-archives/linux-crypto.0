Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488766;
	b=u3rH1kSw++kUFP5QNET84aOCNLP684HC2TZFsbYSnfZdf6Cxf9Ok91RSWLLpTehWdBOA
	 SJ54drix2GCu9nUvD9GJYy3el8Qb0/pCF7EnEZ7BQt1AHMCLqVlPYDgtKiMPm7m6mb2qx
	 39Xa2hOMZkr2Zgbhfa5/qYR48xh8T8x3ttoqSsofXkHpI+M4pqMt0uNGyWjChTokD62ma
	 1F2rjoN+nTvNYFoXBPX1bsF4kF6Wvgqn11rOcjVa6UkGrqE9sHlzVnOsCiSB2/q6uhQPw
	 b8agtwEZfaQMmbklmOBbEMUVpXT1d8nb3VVPR9cJIswyPCK8kXwTej1co1PC8W5vN3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488766;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IKDUzSaiWNpaDlIndJ7n+xwIUl7GGra+crAS3Vto4Ds=;
	b=4lexIYehMOaZn1BNDV6jjTmR82saHFVsMN5uygKCk+1W/P7PSMAYj0RujWhlHiH04Tq6
	 Tj6HFdd6mUfQJpLenVpn1PCXcjvZQ1Vm1Ovyr3biWwZTIZSSUbLwdU0M9m+XlYba+q465
	 Ch4b9sx9QoOzfQTvbIhKT7uQ/ZEemdYUqmAz1G+s1Kw1VCpmuG4vT/k8oo8h+bCJTW+uE
	 YjSG02o0BtNo+ah5pBRlddMUp0txaq/WWWeayZwE4xE9L7ZcWvC4XaK+Nk4GS1ehFavhC
	 /ra4cH7MaM23mMx+n+a5eDe47GcsHcl7vbe9zNxVT0w70s1s/e6g9X7YU/PIpKilinw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khyljEYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805FA606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 20:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khyljEYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7B801F000D9;
	Mon, 28 Dec 2026 20:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798488766;
	bh=IKDUzSaiWNpaDlIndJ7n+xwIUl7GGra+crAS3Vto4Ds=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=khyljEYgxpUhMp3RYIPIn5sT7sh+4MKZxepDsHhDMhWEtmykLi0F/HVNkL2bLE+1N
	 9uWmG2X74E+qMb3i8S0AZ6pKe2zI9FpzqUh92/2LiVQPZQp8CjcNqMNCI1kV/uMHEw
	 vmsKciiLkQN41sW0H48PwQ4Rm09vhExEQ4K4n3vWgdCZq+tehnAjfr9n4+3peJVZdH
	 Yx3ZuvBL6/z+l9DeLXmK1KrSNdQk30a12xjKtibP97HG8u16keGOkiS0oSm7EqeOCl
	 RS7cgcw92HJaR5+YerFolR9/fm1qcgayhL6aUqT03rOL1evs6fWMKTn5ALPOUIQXfG
	 EonsZzsv2mL9A==
Date: Mon, 28 Dec 2026 12:12:44 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Arash Razban <arash.razban68@gmail.com>
Cc: Jason@zx2c4.com, ardb@kernel.org, linux-crypto@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH] lib/crypto: curve25519: Hide remaining secret masks from
 compilers
Message-ID: <20261228201244.GK2550@sol>
References: <6b32bab3.41e00365.2c7bc2.63fb@mx.google.com>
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
In-Reply-To: <6b32bab3.41e00365.2c7bc2.63fb@mx.google.com>

On Mon, Dec 28, 2026 at 11:38:27AM -0800, Arash Razban wrote:
> GCC 16.2.0 turns cmovznz32() in fe_freeze() (curve25519-fiat32.c) into 2
> conditional branches at -O2 and 3 at -Os, on riscv32, 32-bit powerpc and
> big-endian ppc64.  They depend on the borrow of the last subtraction,
> and so on the result of the scalar multiplication.  For example, on
> riscv32 at -O2, with one unrelated instruction left out:
> 
> 	srli	t2,a6,0x1f
> 	li	t4,0
> 	beqz	t2,1f
> 	lui	t4,0x2000
> 	addi	t4,t4,-1
> 1:
> 
> GCC sees that the mask -!!t is either 0 or all ones, and simplifies
> "mask & C" to "borrow ? C : 0".  GCC 13.4.0, 14.2.0 and 15.2.0 and
> Clang 21.1.8 and 23.1.8 do not generate these branches.
> 
> This is hardening.  The borrow is 0 only when the value is at least
> p = 2^255 - 19, which practically never happens, so the branches go the
> same way for practically every key.
> 
> format_fcontract_trim() in curve25519-hacl64.c also applies a secret
> mask in the last reduction.  None of the compilers above turns it into a
> branch on riscv64, arm64 or x86_64.  Hide it as well, as a precaution
> against future compiler optimizations.

format_fcontract_trim() compiles to branches with Clang on s390x z10, so
this is not purely precautionary.

> diff --git a/lib/crypto/curve25519-hacl64.c b/lib/crypto/curve25519-hacl64.c
> index de820a5..40afcb5 100644
> --- a/lib/crypto/curve25519-hacl64.c
> +++ b/lib/crypto/curve25519-hacl64.c
> @@ -703,11 +703,14 @@ static __always_inline void format_fcontract_trim(u64 *input)
>  	u64 mask3 = u64_eq_mask(a3, 0x7ffffffffffffLLU);
>  	u64 mask4 = u64_eq_mask(a4, 0x7ffffffffffffLLU);
>  	u64 mask = (((mask0 & mask1) & mask2) & mask3) & mask4;
> -	u64 a0_ = a0 - (0x7ffffffffffedLLU & mask);
> -	u64 a1_ = a1 - (0x7ffffffffffffLLU & mask);
> -	u64 a2_ = a2 - (0x7ffffffffffffLLU & mask);
> -	u64 a3_ = a3 - (0x7ffffffffffffLLU & mask);
> -	u64 a4_ = a4 - (0x7ffffffffffffLLU & mask);
> +	u64 a0_, a1_, a2_, a3_, a4_;
> +
> +	OPTIMIZER_HIDE_VAR(mask);
> +	a0_ = a0 - (0x7ffffffffffedLLU & mask);
> +	a1_ = a1 - (0x7ffffffffffffLLU & mask);
> +	a2_ = a2 - (0x7ffffffffffffLLU & mask);
> +	a3_ = a3 - (0x7ffffffffffffLLU & mask);
> +	a4_ = a4 - (0x7ffffffffffffLLU & mask);

mask0 through mask4 are not themselves hidden, so the compiler knows
each is all 0's or all 1's and can optimize '(((mask0 & mask1) & mask2)
& mask3) & mask4'.  Shouldn't the OPTIMIZER_HIDE_VAR() go in
u64_eq_mask() and u64_gte_mask(), at least on the return value?

Also, lib/crypto/x86/curve25519.h has identical copies of this code.

- Eric
