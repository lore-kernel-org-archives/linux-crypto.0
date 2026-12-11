Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991321;
	b=Zp9N6dQxapHfR6fh861b0umd80A2KaS254TFjRbtmnbSxi2RtQmpe6I7Sj7QCTyREqN5
	 X774FVyYh6VlyNFxO3HuhdASEq0njR9090P5FYp585FlLLhar5YCdoPtTcizjgroome6q
	 H+av6LVx2RYUhLMaCe3Y1lWCjz7mawVAGhJ7Ql5aCYQB/NVwYEzkfDbXnITx+ror/rYMv
	 GxsWxCGFeKug9F/+q9qsNH7oil+v6rtIscQctOanUiebsrwpkm+6/B23XeV2YPIvVdhsu
	 upQ5+booEOUHT+1UKUXZwUJ4U+LxReeXXFcOfbRu2y3md/BFuq6t9aiquXJvb34mc7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991321;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jTo2TLxmO7IjloSOtCd2nxORv5FbM5f1mgZZ5+lA0Gg=;
	b=w1f22+ofu0nuUAMkHs454zFI6Ox3pzU2QKc+e/WvCZEAzBBkdoDmxYdyHeDXOttHc9pY
	 B4utLtgDx1+IqBVfTFr5erkav/fpIghxC829FgWUK+3vxZvcD77b6aE2vJHhC0c6ahTUl
	 zsKbi1MeW4nhIdX5VVHp40ZzfKeNvhrDnHWf2gC7J+wcgG1SvmSN94s/3zriFH66q7BOQ
	 T16isnOyafwdFBv3C6cZa8SUoZQ1UsFEmGy/bynk6erCWQ946cxFoPkti6+qt/TlL0Fg5
	 2/YmYBH8jxm1vfmhRRoEcPSAPOMpRw4/9xBK1c8M2P63xMXvGhfBhxc/vZo/SY4GF/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=XWcsid79;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8638A606A33A;
	Fri, 11 Dec 2026 12:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8638A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=XWcsid79
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=jTo2TLxmO7IjloSOtCd2nxORv5FbM5f1mgZZ5+lA0Gg=; 
	b=XWcsid79xGTTGMYMsLFNfZpA7StqnILtKMQfKJiBqzBTkBcxTzmxprS9IAUVSRTwRvJDYCVa33L
	R8NEUxrOUHId3pf0qCsiMxNKS1AOAPCWEqsAxF3g4W1NbcrFrOMB8DSGlXv8vofmugEkK5ideouXh
	Du+9V9LA0kglaoyG6qvZvm59fWVAiyA8iCRCSvND4X8JFgmH5ybC9/OC3HQ8jK+Qzr3DYHTVXaxxh
	Z3dYrQzHFlnXVeRCERWj1vV7i8bIABz/xV0zu/I+7IwrW1Ql99aY6rE9QAvs1eHRjMfTbMWURKpYl
	ZjfZlVabbZq9Xl5pglOUaQcfZe341ptPvZPg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzWv-000000082gw-278c;
	Fri, 11 Dec 2026 20:15:18 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:15:17 +0800
Date: Fri, 11 Dec 2026 20:15:17 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Thorsten Blum <blum@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5] crypto: atmel-ecc - fix missing ECDH public key
 validation
Message-ID: <axvpVUecKhLJX1go@gondor.apana.org.au>
References: <20261130124327.200984-1-rc4d5a@protonmail.com>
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
In-Reply-To: <20261130124327.200984-1-rc4d5a@protonmail.com>

On Mon, Nov 30, 2026 at 12:43:51PM +0000, Ryan Prinz wrote:
> atmel_ecdh_compute_shared_secret() passes the peer's ECDH public point
> to the ATECC508A/608A/608B secure element without software validation;
> only req->src_len is checked.
> 
> Validate the point in software before it reaches the I2C command, the
> same check crypto_ecdh_shared_secret() performs for the generic
> "ecdh-nist-p256" implementation: call ecc_is_pubkey_valid_partial()
> and reject the request if it fails.
> 
> Fixes: 11105693fa05 ("crypto: atmel-ecc - introduce Microchip / Atmel ECC driver")
> Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
> ---
> v5: Regenerated the diff and verified. Renamed
> atmel_ecdh_peer_pubkey_valid() to atmel_ecdh_validate_peer_pubkey(), since
> it isn't a predicate. Grouped the crypto/internal/* includes together
> before the other crypto/* includes, each group alphabetized. Removed
> personal validation claim that could be confused with the vulnerability
> having been verified on hardware. (Thorsten Blum)
> 
> v4: Clarified that the missing check is software validation, since the
> device may still validate internally in hardware. Reordered the
> crypto/ includes alphabetically. Dropped the curve-NULL check
> (ecc_get_curve(ECC_CURVE_NIST_P256) never returns NULL) and the length
> check (the caller already validates req->src_len). Validate directly
> from the already-populated ECDH command buffer (work_data->cmd.data)
> instead of a second sg_copy_to_buffer() from the scatterlist, avoiding
> the extra copy. (Thorsten Blum)
> 
> v3: Shortened the commit message, moving supporting detail below
> this line. No functional change.
> 
> Both implementations register as crypto_kpp "ecdh-nist-p256"; this
> driver's higher cra_priority (300 vs. the generic implementation's
> 100) is why it's selected instead whenever an Atmel/Microchip ECC
> device is bound, so the generic validation never runs for this
> driver.
> 
> v2: Fixed the crypto/ecdh.c function names (ecdh_compute_value() is
> the registered callback; validation happens in
> crypto_ecdh_shared_secret()) and dropped the unsupported Bluetooth
> SMP reachability claim. (Thorsten Blum)
> 
> This has not been tested on hardware. The ATECC608A-TFLXTLS datasheet
> (Microchip DS40002138A) describes the ECDH command (opcode 0x43)
> combining the stored private key with the input coordinates directly,
> with no on-curve or range check documented. Its "Public Key
> Validation Support" feature is the Verify command's
> Validate/ValidateExternal modes (AN8932), which validate a
> persistently stored key against a certificate chain at provisioning
> time, which is a different operation from validating the ephemeral
> peer public key given as live input here.
> 
> Verified by applying this patch to an unmodified kernel tree and
> building drivers/crypto/atmel-ecc.o directly (make drivers/crypto/
> atmel-ecc.o), confirming it compiles cleanly with no new warnings or
> errors. The point validation reuses ecc_is_pubkey_valid_partial()
> unmodified, reading X and Y directly out of work_data->cmd.data, which
> atmel_i2c_init_ecdh_cmd() already documents and populates as
> big-endian X (32 bytes) || big-endian Y (32 bytes) -- the same layout
> crypto_ecdh_shared_secret() expects from req->src before this driver
> ever sees it.
> 
> AI Disclosure: An AI assistant was used to assist with the
> analysis and testing. I take responsibility for this contribution,
> per Documentation/process/coding-assistants.rst.
> 
>  drivers/crypto/atmel-ecc.c | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
