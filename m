Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489149;
	b=IoufQhp5P0xg1gNZZQeUrBVQdl9xL4uRvrjRirF7w7zOuI5Tu50fw4zq3ndfQvituSX+
	 BXgWwGugCO1Ckft4oV3XZfWrj7yqqT74hB2uiD2e26MuhHOWTfA+SseStI9mDOz09g1Bz
	 WBpsAibmEollDHLUU/kD2ZYo+Qu/i+qafB8Wa0bIu8Noa3KjhCgkMX8CrQ6epbtF90nkH
	 jdJB3b5BnRgt3pJQS/Pv9k3yRbGwb4JSdOktZ3iNVzDUN7lHpWq4UcCY5mVmQjcg0UTGa
	 TvNO/zEPONL5eGYdtE9hOg3wOIf7IJvi1D/Nj6fjvQ/1zp1P/cF5QqlWm2MNXjEwyPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489149;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TSMPadYpSMaUeLBo9CXOd9gR109Ci7log6L4gMKcrkc=;
	b=0xIGRfHPP7AnhxdAEx7zFRjcC/q7hXL+9ETX5zlJkdy4AdOoobmIrTIbk9pblPC3k1NC
	 NIFd0gOoWiqX/2GiZ7bthSUKb9u8LhPZsEnnPmBjxXBoZMmW0/FrKCYVHBIiGaEHpqk3Y
	 0JtzesW2LPS21RFIz4WuWuhlRERcUr7QYqSrLOLOvOcrxfr3583rbj6wckoV6N0HA47I3
	 LvBWKgkdkra/GOEBUTp+5vvzRt+vw4skXGrTdd8Ip6rNV70MOoeE3ef/oeK3WvWQ+YBCP
	 +su/ugVg9CPVmCHx2C/EmhHUgBQgBFqhO90G6Es0vWhXR5pqUeJVrePGvqJOQSkWkaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=lWSLRn0U;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E8D606A31D;
	Thu, 17 Dec 2026 06:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E8D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=lWSLRn0U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=TSMPadYpSMaUeLBo9CXOd9gR109Ci7log6L4gMKcrkc=; 
	b=lWSLRn0UPkxmOsCnrgZEb3fd6Yg7hi+n3sM/XikHR13+tzb+vnWQN/oPmlEW+V5xmalkPfIk3In
	3PYw7/6Wm9c8HGTri7vtsbKAffnL65+vs4d/MRzQrQ/2JfEbbaZb4QzdlBMr7ATRZnDdGftm3oXrh
	e60lRDM9n6qfTAr6LMLnSdc2jm/iFT5x4LlbavOSCxBarFuNU7jYTtM4QOJj6BEJrD08rbX/f3kQN
	2SNtTegdbNejFky9NcQrSFsauMKx9ldiOGSwMN6eQIgtfzSy3CI0hGQQjBYRuPyN47aQdPTjt8j+l
	hIb436VzBoNAzEiyF+vRwOkcHqMZZphzzYPg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xe52N-0000000AD0F-45uo;
	Thu, 17 Dec 2026 14:32:25 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 14:32:23 +0800
Date: Thu, 17 Dec 2026 14:32:23 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: sashiko-reviews@lists.linux.dev,
	"David S. Miller" <davem@davemloft.net>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Herve Codina <herve.codina@bootlin.com>,
	Christophe Leroy <chleroy@kernel.org>, linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: talitos/hash - Use CRYPTO_AHASH_BLOCK_ONLY API
Message-ID: <ayOB96Ma6YA0gDgQ@gondor.apana.org.au>
References: <20261209-talitos-hash-block-only-v1-1-3c9958bc5f17@bootlin.com>
 <sashiko-outbox-258868@kernel.org>
 <DNGXR4JE4B5P.35DC6K538Q9T2@bootlin.com>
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
In-Reply-To: <DNGXR4JE4B5P.35DC6K538Q9T2@bootlin.com>

On Thu, Dec 10, 2026 at 10:12:55AM +0100, Paul Louvel wrote:
>
> If I remember correctly, Herbert told me that CRYPTO_AHASH_ALG_FINAL_NONZERO is
> not compatible with MD5. Maybe the flag can be used for the other algorithms
> except MD5, but we would still need the code to manually pad and append the
> message size in talitos_handle_buggy_hash().
> 
> Herbert, is there any way I can make this flag work with MD5? Maybe some custom
> driver code in import/export function instead ?

I think this is purely a performance issue so it doesn't matter as
nobody should be doing short hashes on md5 with this anyway.

> > [Severity: High]
> > Does keeping the driver-private struct talitos_export_state break
> > CRYPTO_AHASH_ALG_BLOCK_ONLY when the core exchanges state with the software
> > fallback?
> >
> > When CRYPTO_AHASH_ALG_BLOCK_ONLY is set, ahash_prepare_alg() wires
> > export_core/import_core to ahash_export()/ahash_import() and clears
> > CRYPTO_AHASH_ALG_NO_EXPORT_CORE.  Virtual-buffer requests in
> > ahash_do_req_chain() then pass raw state to crypto_ahash_fb(tfm).
> >
> > struct talitos_export_state is incompatible with standard core hash states,
> > and ahash_export() leaves hw_context unwritten past hw_context_size for
> > MD5/SHA1/SHA224/SHA256.  This corrupts digests, hashes uninitialized stack
> > bytes, and can return -EOVERFLOW or corrupt req_ctx on re-import.
> >
> > Clearing CRYPTO_AHASH_ALG_NO_EXPORT_CORE also lets the generic hmac
> > template wrap unkeyed *-talitos hashes and import generic ipad/opad states
> > into talitos_export_state.  ahash_export()/ahash_import() and
> > halg.statesize need to use the standard core hash state format.
> >
> > [ ... ]
> >
> 
> I haven't investigated this in detail, but this seems like a pre-existing issue
> ?

I think this is a real issue though.  If you convert to block-only,
you must ensure that the export/import functions use exactly the
same format as the generic algorithm.  Because the core API expects
a block-only driver to do this.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
