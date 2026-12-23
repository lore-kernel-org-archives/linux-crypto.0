Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051077;
	b=hf61PD5eBGuIWsvRoWDyjs9mnPH6+qUbb2n+VyIg76zBf7JqOF/NsJ8ebHd5mennF45g
	 +W+7cjcfS8Ax+jZiJOZVpg70oSHOSd10ZYHzTjwNOcSPFMzN7cS6+fqrTgpkKCcn/jIGc
	 11O50yj13qYcQ3coOfU2MVnLsZ4RvCjzIgntqEvRsTJ9wMG+4eyTyjGLiW1HR/m9c0kg1
	 xF5mFjo8UmtuUfMRHYFFJNZXRXTMPYuJgopKyu0KiaExcA7DrjuGjUBcwxQdmmoU9wGDJ
	 GhRlWMTfPk+xgC81rINu+gKTTH8DC9CEhrauENzmw2lgN8JC3TNXfD501D0Q542Yq4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051077;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4wlJ1XUPuDfmPlXv/rgih+c5h+jJmK39nbu+1OQ24vU=;
	b=AFO8lXm9AItp6JrXUdCfTNcAQr/KRfOQQmKiBYvX/3CPUAVhTmOwrXjbUnqSTgAiU5Ef
	 Gtv7D45ZiZiCNJTnpTs8Ov59MdixFceoLBn4DGuQu8uM55bGV0QNLBM9TIglsHTCCkM48
	 6tQy8QzpAfKp8uj1/1apn4IMrVFq06p6G84XMVqihiFPza/hmo6a3YHGGVMae3J4uDJ8a
	 pKUyNj1NDrdR6EmoAR0m4jehYyGAiHevq3o8idi2vk7sA8DEUk3rmZdrEBJRvgLR6SkRA
	 UnDt2BmBorZ5GVIDBGcTntMQlx7EWFwa+BnvKBkL2A37Qz4pIEBFv7evps4XXQcQRWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV07QS1c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800C3606A683;
	Wed, 23 Dec 2026 18:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV07QS1c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 298FD1F000DC;
	Wed, 23 Dec 2026 18:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798051077;
	bh=4wlJ1XUPuDfmPlXv/rgih+c5h+jJmK39nbu+1OQ24vU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AV07QS1cuMy6Z3YSbcw/XdfMQ0RLqOa5LxUcwS3LWj7epKiAaFQwivRord6gg7K59
	 m74nFYh7rgFpgNJm2HhDzwTPFKcIA0iI8o0A+oXxxZeFjMRpqGqHR72JQZnqTnQqf/
	 BZ3ZLc1iBsjCa7khiIoQBAHtMJALuJRovWvEt1K9ahLEhK5VHG4SlM8Swk+Z3u7+9H
	 6W7axfgvHBBK+bmkCT1Ju4oN+EumwsjNl/Lvzkfng5UJTkbQHUPvM2pnGq/m17gnT0
	 t6QLiOVFqU5JhM9KtFAiDTG89DtOv7JzsOFfx0bzzejht/jmFNqrXpsYAibhfSHnxb
	 Qr7q4pkCmQegw==
Date: Wed, 23 Dec 2026 10:37:53 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] crypto: aes-xts: honor continuation requests in
 xts-aes-lib
Message-ID: <20261223183753.GA2660@quark>
References: <20261223175914.94137-1-zhuruofan.zrf@alibaba-inc.com>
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
In-Reply-To: <20261223175914.94137-1-zhuruofan.zrf@alibaba-inc.com>

On Thu, Dec 24, 2026 at 01:59:14AM +0800, Ruofan Zhu wrote:
> The AF_ALG skcipher interface marks continuation requests with
> CRYPTO_SKCIPHER_REQ_CONT.  The library xts(aes) implementation always
> passes cont=false to aes_xts_encrypt() and aes_xts_decrypt(), so a
> partial AF_ALG recvmsg() that resumes with the next tweak stored in
> req->iv encrypts that tweak again and returns wrong ciphertext for all
> blocks after the first chunk.
> 
> Honor CRYPTO_SKCIPHER_REQ_CONT in both the linear and nonlinear
> AES-XTS paths so incremental requests continue from the saved tweak.
> 
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

See http://lore.kernel.org/linux-crypto/20261209173039.GA1986@sol/

- Eric
