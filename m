Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991023;
	b=ZBs9JLLxNuj45qKrcIbPvPGAlnevbWBqBiVxO2INn9rmzljLZYPgsYPsBkYvk2e/Tv0m
	 3+aB9wfYt2KzA+tclzJq1T6idHRrxnDawycUyGCBOu/wx5oJlC6Lxelsx9htn37BANc/c
	 gb/koET3IpTYTS97CPvEZjkZFF0Vd1KBykesDgyoJBu9ieNu58q/OD3VZ+ff90i3UEkkp
	 ihw9XpbjovB/fe8UnbvkDZ3aXxDkk5nJLjFZpz/eDN+K9vDW3O0z2L0TW0hNRtDio3FM8
	 TRV27jlly0SRgDrFK5oPkShpKeEZ7XGYH9sUPpC1q79w2kv3l51nkgKvzNiJcI6P+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991023;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=LsYr55XN7x+ZTW/EEG/b1KCYREq4WO0Sg2fM2VOz/Jc=;
	b=jLKgwK5H8I8HPm5J61wd2JTptU8ZLEaO+/mVt+IWtFoywwwOwq/vET6bAwccU68+CE6l
	 7H0AIGPVAyDCGb7sC5Ug0k2Wj39cijv6glqX3Spi1kzj2Bzj7GpSgCZd2fUsd//9bYVYX
	 L03UlmlKoqX5Hrw7krUnFlS+b20BQLAzCGM582d+rrfUPdw7nfUtQTf0ZfhruDOacRcY9
	 oEpj3pyvOGzTGDrX22EvDif2lohjXua/FcH/C5bubI2M6IqbWVnIAU9po6eJWAS0vk7s9
	 feBQP/BUJHySdCmYPnpfvYbRnuze/tNXhXNPqXWYgyl9qvXr9ISBMbyREn9y/h/gv1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=dwwsdsun;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A9F606A339;
	Fri, 11 Dec 2026 12:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A9F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=dwwsdsun
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=LsYr55XN7x+ZTW/EEG/b1KCYREq4WO0Sg2fM2VOz/Jc=; 
	b=dwwsdsunpu7c0KC0S/sj25r+7XjHq419TCLnxMm+/2qkvXEXxukkA1U7HyK5f/sIycb4RVPaa8C
	CjOCxwZgtQgs/tvSAdTjmGJ12KZ0Au/ug+APOFixoBIjU0tlyWBzDkmQ4PmrwsfAc98T9P5QMmHN2
	duDWuhi8VpomD6JrrLIQo0tJO9ibwFrhdTlq6O2D0eaEFitfUMhKrxvxykg02uUdAVL+/18P4ZBSX
	/0ms7oGLExUKXJhBceq6yElUdIYacRXCS3LHn0W+d2WvWYQHx6mpSY4yowghMujH6B0M0QngLu2W5
	FLU1pJ7/wHuC43hm2YgHuPmCDk9eecn99S4Q==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzS4-000000082YN-3bFj;
	Fri, 11 Dec 2026 20:10:17 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:10:16 +0800
Date: Fri, 11 Dec 2026 20:10:16 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Fei Yu <fei.yu@intel.com>
Cc: linux-crypto@vger.kernel.org,
	Kristen Accardi <kristen.c.accardi@intel.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	"David S . Miller" <davem@davemloft.net>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: iaa - Only set cache control when the device
 supports it
Message-ID: <axvoKMltGbbDnT0b@gondor.apana.org.au>
References: <20261130071327.3120126-1-fei.yu@intel.com>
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
In-Reply-To: <20261130071327.3120126-1-fei.yu@intel.com>

On Mon, Nov 30, 2026 at 03:13:27PM +0800, Fei Yu wrote:
> iaa_crypto sets IDXD_OP_FLAG_CC in every compress, decompress and
> verify descriptor. Cache control is optional: GENCAP bit 2 (Cache
> Control Support (Memory), cache_control_mem) tells whether the device
> accepts CC=1. The IAA on Nova Lake does not advertise it (GENCAP
> 0x671f00801f1411), and fails each descriptor with status 0x11 (invalid
> flags) and invalid_flags 0x100, so no request is ever offloaded:
> 
>   total_comp_calls: 654612
>   total_completion_einval_errors: 654612
> 
> zswap then stores every page uncompressed, which hides the failure
> apart from the error counter and a "cmp-rec" dump per request.
> 
> Set IDXD_OP_FLAG_CC only when the device advertises Cache Control
> Support (Memory). The capability is read once when the IAA device is
> added, and stored in struct iaa_device. Devices that support it, such
> as the Sapphire Rapids IAA (GENCAP 0x71f10901f0105), keep the current
> behavior.
> 
> Fixes: 2ec6761df889 ("crypto: iaa - Add support for deflate-iaa compression algorithm")
> Cc: stable@vger.kernel.org
> Signed-off-by: Fei Yu <fei.yu@intel.com>
> ---
> Tested on Nova Lake (v7.3.4 based kernel, iaa_crypto and idxd built
> out of tree with this patch): 7 rounds of 512 MB swapped out and in
> through zswap with deflate-iaa, data checked with SHA-256 each round:
> 915727 HW compressions, 858471 HW decompressions, 0 einval or timeout
> errors, 0 software decompressions. Without the patch, all 654612
> compressions of the same test failed as shown above.
> 
> Tested on Sapphire Rapids (Ubuntu 6.17.0-42 kernel, iaa_crypto of
> v6.17.13 with and without this patch, built out of tree): GENCAP
> 0x71f10901f0105 on all 8 IAAs, so CC stays set. An fprobe on
> idxd_submit_desc() shows the same descriptor flags with and without
> the patch (compress 0x1010c, decompress 0x10c, CC included). zswap with
> deflate-iaa, 3 rounds of 512 MB each, data checked with SHA-256: no
> einval or timeout errors, the same as without the patch.
> 
>  drivers/crypto/intel/iaa/iaa_crypto.h      |  3 +++
>  drivers/crypto/intel/iaa/iaa_crypto_main.c | 16 +++++++++++++---
>  2 files changed, 16 insertions(+), 3 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
