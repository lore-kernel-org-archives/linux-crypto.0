Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005405;
	b=H5d7UOb2W9HT/MyzG1UH7oSd2j3Y9L4pyiE7tPBmMeghINHvlo+Bo2OztkkwSLRlkbtm
	 JQXH5U8oqeysgTnn+15aLG67KTrM8HD4hy1fZNMaRuVxbP9iq+wgeTr0VYSgzHEbsvG0g
	 rS03zRgUn0tlRRaAIEHrDXY8wTCEBMB1F251TMV5WGZcUjzOWQgr2BdJOTU3z4m/pMd11
	 VpfKxGzb50DrZZg8qOuv9rHm8IPkhfveKnAjJetVQ8Od7K2PCgsk777GRwmnE7/lvZR7W
	 zy0S63cx5Ly00bHS6NQ11OOgwv+7p7iPkBETQLnwlIMEWiZhcwDTqTigXvrny1A31MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yH10imJlgtlW4A+fJFZRG6FqreyEMmEnoEFnwbhqlmI=;
	b=ww75ZtUVSmte+uyJ4fZHlWNP10Mcyam0W5uqkYDrzQ+ftBND6RghgfFCekwNuLQirdIv
	 Gqr5LE6SuNiT0tUKFth7Tp7JtCxpWUu7AtkCRl/pCTA5DTEmuHfydLcNUABSE/qDsFBUh
	 gLb6vBrxsJXA8HS4SSWWviR22hQzAEPn0ENa0I9ri14KB2R1oHJ+pxUIzdQ9DxrOuahcq
	 CExXKBzUfV2xa9EY7+k5QcrIw0wIt91f8thfC7PbvP9JW11GGnJbXSFGGuXjKAskEN9xH
	 oDXzBjiuwMSCZrNAxp2Dzz0eDtfNb1/Cdd0JlBoVIB8acIkFxTuVYgOBM+Na1yAdsWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJ8f+FKB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58F9606A33E
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 05:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJ8f+FKB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 909EE1F000DA;
	Wed, 23 Dec 2026 05:56:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005404;
	bh=yH10imJlgtlW4A+fJFZRG6FqreyEMmEnoEFnwbhqlmI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mJ8f+FKB42ILySVAUysli9lQn2/o6o97S5PWBsksH/AE1/emXGQZeBxFGZEHaOyyC
	 EEBhHauKaRQub7DFYci6mnqwX9u4dB4I980nVnsp/lJL1HHkALJu8T6oOHDDS8jOtp
	 EJ16XQusjdameXitDYt4tEJ95640haKMzFZ+Vp/WQr/htsj1bg4fRyoK4lOKovSyfG
	 0UZgEo9Sb15ilmXL4La88XTl/bF1KIPyAFa1qAE3QACIchCBPwDlglWYOSaUMotfHl
	 abXC19zwQxnOq/zaJIohft1OW1A//XNx+Tigcw1/Q/3GP8qzuGr2onEHlc6fo8YegF
	 SmYTjy5YfoHoA==
Message-ID: <sashiko-outbox-285609@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] crypto: hmac - Prioritize HMAC library over
 template instances
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Ard Biesheuvel" <ardb@kernel.org>, "Jason A . Donenfeld" <Jason@zx2c4.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
In-Reply-To: <20261223054711.170101-3-ebiggers@kernel.org>
References: <20261223054711.170101-1-ebiggers@kernel.org>
 <20261223054711.170101-3-ebiggers@kernel.org>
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
Date: Wed, 23 Dec 2026 05:56:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: hmac-*-lib priority 310 shadows priority-300 hardware
  HMAC drivers
--

commit 55b4b5951817b3c096fa280653832b383b06886f
Author: Eric Biggers <ebiggers@kernel.org>

crypto: hmac - Prioritize HMAC library over template instances

This commit raises the cra_priority of the six direct hmac-*-lib shash
algorithms in crypto/md5.c, crypto/sha1.c, crypto/sha256.c, and
crypto/sha512.c from 300 to 310 so they take precedence over hmac()
template instances wrapping the underlying hash libraries.

> diff --git a/crypto/md5.c b/crypto/md5.c
> index c167d203c710a..125b187c81987 100644
> --- a/crypto/md5.c
> +++ b/crypto/md5.c
> @@ -196,7 +196,8 @@ static struct shash_alg algs[] =3D {
>  	{
>  		.base.cra_name		=3D "hmac(md5)",
>  		.base.cra_driver_name	=3D "hmac-md5-lib",
> -		.base.cra_priority	=3D 300,
> +		/* 10 above hmac(md5-lib) */
> +		.base.cra_priority	=3D 310,
>  		.base.cra_blocksize	=3D MD5_BLOCK_SIZE,
>  		.base.cra_ctxsize	=3D sizeof(struct hmac_md5_key),
>  		.base.cra_module	=3D THIS_MODULE,

[Severity: Medium]
Will raising cra_priority to 310 shadow hardware HMAC drivers that
register at priority 300?

__crypto_register_alg() prepends new algorithms to crypto_alg_list, and
__crypto_alg_lookup() only replaces best when q->cra_priority > best.
Previously, priority-300 hardware ahash drivers loaded after hmac-*-lib
won lookups and replaced spawns in crypto_alg_finish_registration().

At priority 310, hmac-*-lib (here and in sha1.c, sha256.c, and sha512.c)
unconditionally beats eight priority-300 hardware drivers, including
safexcel, atmel-sha, tegra-se, and ccp.  Callers like IPsec AH in
ah_init_state() will fall back from hardware offload to CPU execution.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223054711.1701=
01-1-ebiggers@kernel.org?part=3D2
