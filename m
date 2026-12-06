Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796522963;
	b=yeYsqHDPUR4whkTSyt3rxe3u8sOZvpWG2nr+bV6SJOHMS5fyIsZZ0Vf71HxEyBHAvKbB
	 NqqHE3KppvFKBjd+Hxn4jNuCJs2zOq6z5LznJZjnJDIQIV9aprP8TFz7WiNB4WjjO9qy4
	 TjZ2znkYCKUy1MXCkURDaf0SRKooQbsc1CseCCmSgY2VVUr3vhcvo4V6ZOTuXAZOqljQU
	 dKgDU/JPzmZTEoJecqkzQ0ymrNpIHsQG3aUOjVUpjvuKUHLvELYfIbNxA7uTeeHGdeGnB
	 5/6rekGGBIg/MVxi+IdtXyqeogUjP50d0C8PDEUkxAH/izGp5Z9nBGBjub5c0FfgjIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522963;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=14GBlVGuHdYHFGUg56rLrd+339Bt3V/MB5fIfNm+8yA=;
	b=4fn1CGjha6XR2msQDT4hA1MBsn8Y08aMazbyfQLM3ZWdRq84GMhIy7emiUOd8EXoDYOe
	 c5TcbBg7yS3E3t0Ajb5yyCOHGQ+Jzb++i8fZmzt1v7LzDQYzZ9xgTAPPWiygt/HiH+j9U
	 Tcss+vH9A3WwPqbioZnA1j2hdUKsi3ODPI2dal2KZE5lG7SvGD9xa9Vw0gBquwjh4++Im
	 DEW60mlP7ByYo+G9B7Lz3Ys9Rk92qk+9A4J30QoZ/Y69DLz1HTAqHGCBdrVMWT+NYwvkX
	 cjLfY+bF297DAuH/eWPrbK3c4bVdJRKocch+Df9d5ZsSMdicRkX+2N0yC0klKGJRlMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGxLXAaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5A5606A31F
	for <linux-crypto@vger.kernel.org>; Sun,  6 Dec 2026 02:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGxLXAaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 691FB1F0092B;
	Sun,  6 Dec 2026 02:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796522962;
	bh=14GBlVGuHdYHFGUg56rLrd+339Bt3V/MB5fIfNm+8yA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fGxLXAaTV6NVoiYhgfE7tjgr5bV1chihLtQFX8VF0ho/L5IX1iy8jcWIoMv9WzTnF
	 rTNTitJCD+N45JuOXSIwqVi5guotrdECS24zm6CjIzsC7+X5UoMrIh4ROKBleQopzY
	 KCgsgQiPpFZD14U1MQMePOMNhj+Nl4+vX4N9ST0nQL1t7wr6OpuG9cLP46ZtKmxBFf
	 W166kXny+f226H79RRh2WtDQGwqE7B5CTCdRCPUbkLpitt14g4y1cr3qE2Cs+HOSIV
	 UH8wUjHhC9F0pyG7HsDBplBoiBQRjmZkr9cVUUEhpW8MtLYHWCEAi2o/9ai01ht2Zu
	 rL//KJNlXZsOA==
Date: Sat, 5 Dec 2026 18:09:20 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>, x86@kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: Re: [PATCH 00/11] Migrate x86_64 AES-GCM code into library
Message-ID: <20261206020920.GA362402@quark>
References: <20261129200245.146503-1-ebiggers@kernel.org>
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
In-Reply-To: <20261129200245.146503-1-ebiggers@kernel.org>

On Sun, Nov 29, 2026 at 12:02:34PM -0800, Eric Biggers wrote:
> This series is targeting libcrypto-next.  It can also be retrieved from:
> 
>     git fetch https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git aes-gcm-x86-v1
> 
> This series migrates the x86_64 optimized AES-GCM code into lib/crypto/,
> fully optimizing the AES-GCM library functions on x86_64.

Applied (1-2 to libcrypto-fixes, and 3-11 to libcrypto-next based on
top).

Acks appreciated!

I folded in two minor one-line fixes that weren't worth sending a v2 of
the whole series for.  First is for better codegen and to avoid a false
positive warning at W=2, and second just adds an extra static_assert.

diff --git a/crypto/aes.c b/crypto/aes.c
index b2717f66fe65c..2d884ff8c6945 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -850,7 +850,7 @@ aead_sg_get_linear(struct scatterlist *sg, unsigned int assoclen,
 		}
 	}
 
-	if (tag_len) {
+	if (tag_out) {
 		if (off && sg->length == off) {
 			sg = sg_next(sg);
 			off = 0;
diff --git a/lib/crypto/x86/aes.h b/lib/crypto/x86/aes.h
index e0c65904eef09..fef09cf317b21 100644
--- a/lib/crypto/x86/aes.h
+++ b/lib/crypto/x86/aes.h
@@ -410,6 +410,7 @@ static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 
 #if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_GCM) && IS_ENABLED(CONFIG_X86_64)
 /* The assembly code assumes the following offsets. */
+static_assert(IS_ENABLED(CONFIG_CRYPTO_LIB_GF128HASH_ARCH));
 static_assert(offsetof(struct gf128hash_key_x86, h_powers_xored) == 0);
 static_assert(offsetof(struct gf128hash_key_x86, h_powers) == 128);
 static_assert(offsetof(struct gf128hash_key_x86, h_powers16) == 0);
