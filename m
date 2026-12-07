Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627850;
	b=lox1wDFV3MhUeHBs5wGnnhOvRmtiMu2Ox8DP/EWWTTUZhDOJY5zz4nHDiJS1dbeomvBo
	 34nCPCn16xdQtmSLkAKfKOtG0YCrZaJMSpWo1NcERlAZuU0nNJ0Ken31FmaYJ5sKmrETx
	 nWIXcfOk9fbZ9pSt4ZgH7cSObWYiolFWREtInTYI/q+1r/HKYZyw5zOxgIvSPTVlEuhY1
	 meg8zQAXiCuJllDhm7yB8xB1AZ11tFyouTfT3n9ToKPg5/lzf0L9NP2X+ASO0aWPGxo6F
	 7z0elnNnXZIm3URf/LimoY/mjQFgqpvjI8hmb6i7+D1MRwjc0KQR+tC+DmefeB2gPEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627850;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=JogKVV8aEgiZ03+u76FBuC93SHfvf7gf22aCqDvDq7s=;
	b=piGkBuTCf2KPs7Xz4IKuXCIvJv5gcgcKbYXsvkwTQLWaDMNXIN1DIkvduVvQOZEbG0T7
	 1oNjcmz8b6XL18Il+Eh470RUuqFXvlsekQ7+Uf/vtLmeltEN8TGxswoRH8nr164luOMew
	 w5AWkkpnCRzQAZqSXSGXHrK0iYG5FaU0cEzN+oclXXKauT0/3xfMIqHCgFKaHatLLukcz
	 vLl45Tr8FqyqZIgCA9QEgeqGOTjBc/2w/W18BBbQwILtgR5eNIK2HHaydje4/IBjC1kex
	 sC8hUKHbtw3cmgargYFyNoPqPrnc3fB7RfcZHQSu5i3f88aA/slAmEzXF3Syqy1r/tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oz1zDar6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078F3606A321
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 07:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oz1zDar6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 424D01F00A10
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 07:17:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627849;
	bh=JogKVV8aEgiZ03+u76FBuC93SHfvf7gf22aCqDvDq7s=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Oz1zDar69BcMbu0sVh/oWaRyzcfgowMWsPtH/94inARID515xrvOxVzRnHSB5i4az
	 axp+xUbYdVWHe1JnpRRmg0fsD7Kdo8aCx8KIijb7CVjauOjEJEFkrInXxwfxJOE01O
	 Ysgfpwmcj1KlnbV+qB9QCen69jaNQgJUDZ3gruiB+MMvLI9gOWMcjlsPISEOigQ0K2
	 /+F6rRQUmIAXKaby89Rz0EP4/DrefxYysZFPRT75D2LdIM4spLf9m+yxV2csqigFbO
	 rcfpL3/kxW/TeUczeF9tX4hLilgSrV+nb7hYBaoKwadkI9E40RiTSl16+v6PZa8h7T
	 4MF044JfR+PKw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 6B864198003A;
	Mon,  7 Dec 2026 02:17:27 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 02:17:27 -0500
X-ME-Sender: <xms:hV0Wa42gCj1G7xVbbGJGxUwWSYuadyeY8kHXrt7hVkv_dR9vezNb9A>
    <xme:hV0Wa97dT60OPLaqphiMtz7bNZQdM70c8jKWSfUNKpqEkWaQSNMkyIgkEsp5pbhEr
    g3qebypOfUYXdJ10h0WUwBlredwxZwzST7PpewaxGFJ-dN6hYgPunk>
X-ME-Proxy-Cause: dmFkZTGp3HHtIrXBvUkqeDqsNPqMr9/qD2BI6Lzwf8ESCfTfJ58jFRsHI1qGqZsAVk3+vC
    Um7RgIVN4UPcQTOEpwbwZ/XpfTmvrLK6QqeSaa0ksAlpIrqFxvuFhvdK0otVO2bpCO88gj
    JkO3xOlgioWlKbbd2LvTlAqKiH59Y/cUILqHu+ikkn//F+/0k/zYg2ecsvRRo/iekC8uQQ
    e+Yqzq7hdBUx89TCRZu6fwwMifYvi6+CF+fjp0xfCipWb7yGcrU9aGeM6SdlhjCPMShDxk
    kTaFtBNTk/OCv/Hl4Kaya5+xHtpNUwE4fTLveOUVwtDAnUX/YerpYgi4ZrTDgj+HPzMPSh
    yFH/It5HzGqeAd4lngCaKmf3gG9ths9LGrhgsSf4VWFuSaU596XKUk7c6cahQ4NfykwYbh
    y+bS4ryoycQTozLk6BKBMOahGtjvDBqsytNYkj7yfXmVtt/+zUsdm7kVbtARRkvxoFzxK6
    yTlXr9qGSqffhK3MDcIf3a/7WYFGJiucXU8Bk1tJx0hDO8mDANvPgEA1R+JubDMRn9a8Gb
    gnVwHVFcrBQM4FBNpcv2GEIkHVyZHGKQRUSjGO3JOuLQGz9axJLAJGum42H6DZfRp6NB+T
    sKoDsajfwHjq3/IArTuoct6EC+dzj1p4xIh7TJ2py7QGSWZDq2YiS63zYqxA
X-ME-Proxy: <xmx:h10Wa6gFt3ofGa7P3XLTPDYQBG5MKLgu5NeLd8H4y25h71wzrWCMWQ>
    <xmx:h10Wax4_D7GkzGMemvyP3LUJNAen17Zr5sxwn2o4V574rZZ3GKWnxg>
    <xmx:h10Wa6Zm7ewhX4lY-0CPmkAYvWrNX2jutJN2VhKsMHZ2wyJrmBQ4JQ>
    <xmx:h10Wa-4C90W1PhFejEzSUAG7VDevXN0uqZpZlSi_xpucFO2b271x_Q>
    <xmx:h10Wa1DQSwPWEU1pyE0N5V4D2SfinEuf1UnNGkdVhWeQSgPLKBhWwX-c>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4CF89F80096; Mon,  7 Dec 2026 02:17:25 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 08:16:55 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Jason A . Donenfeld" <Jason@zx2c4.com>,
 "Herbert Xu" <herbert@gondor.apana.org.au>
Message-Id: <b68cbbd4-19ee-48c5-a7e0-1246d98fc5d1@app.fastmail.com>
In-Reply-To: <20261206205118.172271-1-ebiggers@kernel.org>
References: <20261206205118.172271-1-ebiggers@kernel.org>
Subject: Re: [PATCH] lib/crypto: arc4: Use a u8 array instead of u32 array
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sun, 6 Dec 2026, at 21:51, Eric Biggers wrote:
> ARC4's state is logically a permutation of 256 bytes.  arc4_ctx instead
> represented it as a u32 array, wasting three-quarters of the space and
> making the struct too large to allocate on the stack.
>
> It was actually implemented using a u8 array originally, then got
> changed to a u32 array for performance reasons in 2012.  See
> commit d366db605c8c ("crypto: arc4 - improve performance by using u32
> for ctx and variables"), which claimed ~33% speedup for AMD Phenom II,
> ~5% for Intel Core 2, and ~7% for Intel Atom N260.
>
> It's time to revisit that choice.  First, with ARC4 now being provided
> via a simple library interface, a u8 array makes stack allocation
> possible.  Second, when it's embedded in other structs, the smaller
> state saves memory.  Memory is often a bottleneck on modern systems.
>
> Third, ARC4 is a legacy cipher for which performance isn't very
> important anymore.  And, as often happens, the 14-year-old benchmarks
> are outdated anyway, and even in a hot cache benchmark the u8 version
> appears to be faster on most CPUs:
>
> - 6% faster on AMD Zen 5
> - 1% faster on ARM Neoverse N1
> - 5% faster on Intel Core i7-3770 as previously reported
>   
> (https://lore.kernel.org/r/c52bd8972c9763c3fac685d7c6af3c46a23a1477.1619983555.git.christophe.jaillet@wanadoo.fr/)
> - 24% slower on Intel Sapphire Rapids
>
> The one negative result, 24% slower on Sapphire Rapids, could be fixed
> up by optimizing arc4_crypt() to avoid store-to-load forwarding stalls.
> But since this is a legacy cipher anyway, just keep it as-is.
>
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  include/crypto/arc4.h | 2 +-
>  lib/crypto/arc4.c     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>

Acked-by: Ard Biesheuvel <ardb@kernel.org>

> diff --git a/include/crypto/arc4.h b/include/crypto/arc4.h
> index f3c22fe01704c..f1f4f6bbb772b 100644
> --- a/include/crypto/arc4.h
> +++ b/include/crypto/arc4.h
> @@ -13,7 +13,7 @@
>  #define ARC4_BLOCK_SIZE		1
> 
>  struct arc4_ctx {
> -	u32 S[256];
> +	u8 S[256];
>  	u32 x, y;
>  };
> 
> diff --git a/lib/crypto/arc4.c b/lib/crypto/arc4.c
> index 4e950e1e66d08..a3a0a98020de8 100644
> --- a/lib/crypto/arc4.c
> +++ b/lib/crypto/arc4.c
> @@ -37,7 +37,7 @@ EXPORT_SYMBOL(arc4_setkey);
> 
>  void arc4_crypt(struct arc4_ctx *ctx, u8 *out, const u8 *in, unsigned int len)
>  {
> -	u32 *const S = ctx->S;
> +	u8 *const S = ctx->S;
>  	u32 x, y, a, b;
>  	u32 ty, ta, tb;
> 
>
> base-commit: 84a878a7122a3d341e8ec2675cf9ad2d65217c6e
> -- 
> 2.98.0.rc0.2.g460126620f
