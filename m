Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991677;
	b=06hEHY4jwDs3bLB63G1VEl9T4dcsYGrfIUvmB3zAvZDOfH6x7cK/qN8IU8c7l4YWJ/8n
	 xH0kHT9vPmcTzDgL0RC+IrxjUBD5an42hYYWcQNj95U6WwoZ3neaqYEaZduFXJMhRV+Kl
	 uuIjcELLVK1yUPZHKWFbtNQiLi7qyTDY1TZy+4DuU+BJX9FP/AnwcXP+nmTE3Jby1+bBo
	 LtO1O4XEQc1E5SOnjV80FzkgKx7f+HDWaxvbV8st/ZuaDZFNz7dVsGFwMG55hgN646diC
	 NfiqZOYz+sl6jhGK0z+pwsCImRcoQfTU7vbJLrlH1l/i4bRm8w3AcqrvWfhTJ+bPJ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991677;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XkrcFKTFoahVpA6+f63LioQQEGf8lyJkhJWrrqgj5qw=;
	b=tDDK87BzBMDLzkeJE7WxrOQZ+gVN/YtgppMsueXWlOH+A/rTWHRQoQ6z8DXyxWP0tidu
	 rtjpj3P9F1emwUAb66L6D/50iwJgr4PD/9u9dikhVu60YXedeSYULBErek7S570SsCUpw
	 6dmhdkEwdLfDwIsbrSBBiMdMEy7J7hBgoBfAcG6y8Ar7/4IjWI/M6uziHCMYmbiQyk1fM
	 I/T6LmIACu7hP55W27d+jE2ufhvYnct0vSpvzURfIBej3TiNd2Y94b247WDQoVMZughxq
	 49K79/KuUVOLhT+pf4nzCw4bf1nmGdrVD/dZA/mlyQhxmZut+PwwKP0on4O1qERUirQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=iqUKBVvk;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F93606A31D
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F93606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=iqUKBVvk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=XkrcFKTFoahVpA6+f63LioQQEGf8lyJkhJWrrqgj5qw=; 
	b=iqUKBVvk7KnGkPeQg4VDc3gPrxZW5yW9qL6Phew1E7LsYap5DZwpaDSoywb8JeqpdbWSR5xjaJN
	XISzpH0OA2QIMKoNd4+DckOh2zglXBdKIMzRlnfCpfN8qzIvvgMN1s5FpC3d+ms+n8Z50NC5eMFKI
	EmYU72ucqXs9YoAH7Z4AgDwR+WvJxdm6I4c0JFyi4i5+p3YBgRIl/hZK7iLyfyJPiYqJIQMu+vZKz
	08WZ+TTt2B9qCWtsBti7p8DWzhhSTve5tWmpTH64aVlj0UVxP4PfHFEdDELd3IQR0E0JM/echukK6
	RoCxHLE9NdLtxOsgXmRgnCcfoeFiS3mqLl7w==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzcf-000000082om-08X2;
	Fri, 11 Dec 2026 20:21:14 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:21:13 +0800
Date: Fri, 11 Dec 2026 20:21:13 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Keisuke Tsukuda <tkdkei@outlook.jp>
Cc: "horia.geanta@nxp.com" <horia.geanta@nxp.com>,
	"pankaj.gupta@nxp.com" <pankaj.gupta@nxp.com>,
	"sahil.malhotra@nxp.com" <sahil.malhotra@nxp.com>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>
Subject: Re: [PATCH v2] crypto: caam - allocate enough space for blob
 descriptors
Message-ID: <axvquYXVdSFlY-oM@gondor.apana.org.au>
References: <20261202144433.63570-1-tkdkei@outlook.jp>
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
In-Reply-To: <20261202144433.63570-1-tkdkei@outlook.jp>

On Wed, Dec 02, 2026 at 02:44:38PM +0000, Keisuke Tsukuda wrote:
> Commit a703a4c2a328 ("KEYS: trusted: caam based protected key")
> replaced the _intlen sequence-pointer helpers in caam_process_blob()
> with append_seq_in_ptr() and append_seq_out_ptr(). These helpers append
> an external length word for each u32 length, but
> CAAM_BLOB_DESC_BYTES_MAX accounts for neither word.
> 
> The trusted-key caller uses the 10-byte "SECURE_KEY" modifier. Its
> 12-byte padded length leaves four bytes unused in the macro's 16-byte
> modifier allowance. Thus, when the DMA and CAAM pointer widths match,
> the allocation is four bytes short. On an i.MX6 Quad, "new 32" builds
> a 48-byte descriptor in a 44-byte allocation. KASAN reports a four-byte
> slab-out-of-bounds write at append_operation().
> 
> On this 32-bit configuration, the protected-key path would build a
> 68-byte descriptor, beyond the observed kmalloc-64 slot. This path
> was not tested.
> 
> Allocate CAAM_DESC_BYTES_MAX, the existing 64-word descriptor limit,
> instead of maintaining an incomplete blob-specific size calculation.
> The same trusted-key operation completes without a KASAN report on the
> patched kernel.
> 
> Fixes: a703a4c2a328 ("KEYS: trusted: caam based protected key")
> Cc: stable@vger.kernel.org
> Reviewed-by: Sahil Malhotra <sahil.malhotra@nxp.com>
> Signed-off-by: Keisuke Tsukuda <tkdkei@outlook.jp>
> ---
> v2:
> - Add the stable Cc and Sahil Malhotra's Reviewed-by tag.
> - No code changes.
> 
> v1: https://lore.kernel.org/r/20261124002830.35444-1-tkdkei@outlook.jp/
> 
>  drivers/crypto/caam/blob_gen.c | 14 +-------------
>  1 file changed, 1 insertion(+), 13 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
