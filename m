Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555927;
	b=16N04LZCO4IV3vbzkuGBtt8I5YObvnUni9MG/BiNYzX6ycINDSdetTGoPpLS9ZQjdtjq
	 0dOegxsTzVQPnLNSxy1u7uZOl7rjUD3vuADn/5lMN2GoPv6N/svkapAvyyeJIgqo4ZVul
	 51Cmx3dBhJ6BhvWVIYqaOQ51qOyMb92/bxytFxxU7XqxbIbV5nNToKjEsIGGeQa/zfKg/
	 rC0mUWZK6myRTII8Od8j4ecG2wLFjgulvztcRXun/0a9nyhacUMglEXah/3JZR8u/dx9L
	 sx4O2hPUcf/t0RA8UN2cqTLEDcGvaeoWXyB8EQ8EJSofr5/F5f9qT8iRwhudsyUOByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555927;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yV5H1GGC/nu1kX2NWd9S27kh6u7i4N4QXS7zGb2Jvhw=;
	b=N8AEzhW+LDfe4pWubIrL8lQaordRXnLI9+bLx/LjHlqLC23sQ/dxVsml19tnVMd3oeoS
	 P9Lf4+8xGEud4F+/FxiwzbRc4NwuzXS3OkQcdWu8D+A1d5L1omi+ALX9Gljw/PlNFrYNJ
	 CNbLqcoTKbJGwyaMQiwIE7VikLYVeSbILIsVzXJyvznS4VgipUzb55OcA2Zp3UgHvH1Nr
	 T864k5PWhm8GyM/tse0KG07DR05VVQTEQVin+gzJopXPooEKzhCzT9d/HbkQ5/N9yD4FF
	 3HcovLZsdnF6rKQMoviA52Lo8ebk5yXejcYIDr/PD6jEtxjLV3NSjzp/96W5f0VGAxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mawJgStN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C41606A31F;
	Sun,  6 Dec 2026 11:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mawJgStN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CD221F0092B;
	Sun,  6 Dec 2026 11:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796555926;
	bh=yV5H1GGC/nu1kX2NWd9S27kh6u7i4N4QXS7zGb2Jvhw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=mawJgStNdkPbLGzbI+1m/fMAx1GTMD6M/BxWk/55WNEZYVHbHgnfM4iqwFXyPBnaJ
	 wG10eUlQhQ3Z6WRRmqv14vxTIvKT9ZDiT0oKwjhlYI8kbieM+wLweUMrReRZuaRhq1
	 J98COJggdAhGI67KRdoaJ0c6CxoGZpCyDdwN9emAZQgSHWOzJYiTwpryI5GCS2zLHV
	 cRGmcaf1jughYpeX/9u0dxy+ewkq0Wt3Lno+rJCFHmfzdtKoFnXxlPX1NBzxbAjIos
	 pAF1aLYvB8M0ZBxbooXRQE8exn+qk4HPfuG7JcJ2VLnMxmuq6HjdFdJbCrzznJQe1G
	 5NyVNna4xM1/w==
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] crypto: tegra - Fix empty message check on cmac
 final()
From: Thierry Reding <thierry.reding@kernel.org>
To: Bruno Meneguele <bmeneg@redhat.com>
Cc: linux-crypto@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, herbert@gondor.apana.org.au, 
 akhilrajeev@nvidia.com, thierry.reding@kernel.org, jonathanh@nvidia.com, 
 thuth@redhat.com, stable@vger.kernel.org
In-Reply-To: <20261204022632.462133-1-bmeneg@redhat.com>
References: <20261204022632.462133-1-bmeneg@redhat.com>
Date: Sun, 06 Dec 2026 12:18:35 +0100
Message-Id: <179655591562.255673.13069165356010184266.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1390; i=treding@nvidia.com;
 h=from:subject:message-id; bh=xxbaFiLKshT0O68S5CRHkRwIbRBTfEkBd0dpsfTOM1o=;
 b=owEBbQKS/ZANAwAKAd0jrNd/PrOhAcsmYgBrFUSQFSNRnPbgvaP4Q+W8FP5wGhG1wvNqQTn5g
 LopbbHe9EOJAjMEAAEKAB0WIQSI6sMIAUnM98CNyJ/dI6zXfz6zoQUCaxVEkAAKCRDdI6zXfz6z
 odWyEAC3uGHK7jywpw44JB5tyYv5Q6/va4B/14Rer5hKhGF4HmU5QebiWYosvA8TNcx/jrOOS4D
 JmpnHtWPE1eyBcufoW8LU4VgNEeEO+xQjkBPXkpnTkQ9r8jHE1gzr0fPPs5/xmX4gStRH0mlxWc
 eh36u2FD4zDQaN8yWMBRNyXGZ7p6W/lvFMoXvh5aocuM8PexWmMc2AQX6qXYpzlYZzpmAZ7CEid
 BSGPZCpXxVfHHsBxzPMSGPIcOMscBnnrP+hfww1V/e7TM0Fk2WzbEF/naLxGGJXJeyd9rEm+na/
 g1h3Nk0K2z2AgZUCTVrfVywAT2/d3GD3K2DG/GCCSC9OPfoLCvS65Ko3ccLA34+PxQmeEsNXuLK
 J6xtNJUW4VgocBu7ed9wsyG5ww4aU2toMKCHkG1+IG2YK74jQxk/VUOcUf+KXvkySdsBfIRcdmd
 fCGskCMyabSwEaoFt77BK6xaS7uTBtpByHmB8fySZP6dLBYb+7iDcYIMbeZ5clR9ODTWcqjnQ5f
 onesUtHlzr9r4IfiOeqxpws2TtIz8Xjm7wvnBjuA/zpc/bP1kcGRGGy1CK6HvlnFqbSc8+tCP3q
 ZVWXdtckewe/rXuxr0qBNTnscz5hBFgxI4WukHPRZIt0pgEGLo0aQkaTw3Me1XavgG4hEUzki0W
 AOS8QavzSVZW+oA==
X-Developer-Key: i=treding@nvidia.com; a=openpgp;
 fpr=88EAC3080149CCF7C08DC89FDD23ACD77F3EB3A1

> The fallback tfm is being called on tegra_cmac_do_final() with the assumption
> that the message with nbytes == 0 is empty, however tegra_cmac_do_update()
> always keeps the last block of the message, full or partial, in the residue
> buffer for tegra_cmac_do_final(), while req->nbytes is always set to 0 by
> crypto_ahash_final(), meaning we have a request with nbytes == 0 but
> residue.size > 0.
> 
> Checked on a NVIDIA Orin IGX system during its self-test:
> 
>   alg: ahash: tegra-se-cmac test failed (wrong result) on test vector 1,
>        cfg="init+update+final aligned buffer"
>   alg: self-tests for cmac(aes) using tegra-se-cmac failed (rc=-22)
> 
> And no self-tests failures after the patch applied. From /proc/crypto:
> 
>   driver       : tegra-se-cmac
>   module       : tegra_se
>   ...
>   selftest     : passed
> 
> This commit changes the check to use the residue size instead of req->nbytes and
> also free the residue buffer on the fallback path, which was being skipped,
> leaking it on every CMAC of an empty message.
> 
> Fixes: 0880bb3b00c8 ("crypto: tegra - Add Tegra Security Engine driver")
> Cc: stable@vger.kernel.org
> Suggested-by: Thomas Huth <thuth@redhat.com>
> Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>

Seems fine:

Acked-by: Thierry Reding <treding@nvidia.com>

-- 
Thierry Reding <treding@nvidia.com>
