Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991669;
	b=Xbu0s0ss2uY4ce09ZQrG6k/+NZd/T1mvtT4+FOipySvzSOKWHrqIzuqULCYWqAT82bN6
	 K3UuDmQkGTX6AjDOhOoF66Hh1s+4P1LGqxR0JkUZaLsuEDAUY81ksChxwwnasGPI5dcg3
	 575UFLVPpUjFGpudZ/z12slzqEf5BZCWhQWDh3edF/TY3nwVHVSgYaU6wVjSx/5S8Eb/H
	 /AyzvwGS5wsv+1NrnGX/jedqS2j2iz6eCgD8jxHUcKd31LHQxJPNM95jOPoaUMMkYZiBG
	 g7U4z5zZVJ64zexo0JqXn+bQijjAdxgMYQPgl2pQ0y8ppS92YYIgz3gRJAlEB+WHWbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991669;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cj1eaz0sD84LOBWPlojSNKWZ6dhjSE/b8tW8S9lMlro=;
	b=We8fZpp6nfb4mV4z4I1PVTioSnnkcJijqpTweOzhT75lrwDSF9fN086xc/7wiWqE5HdQ
	 mMMr+pkRCoLy+4Sj0sYka91nJpAqMkoXAdvwlMoH2T40NRjygqIBecIA7LcljLWQ9UE4H
	 FNVaNxiB5HIK03px8gKq4UAGCCpdMX0nYkFarJZ98WFDlMu53OQKY23ZQyoAm2wvh/2zM
	 SN8AF8dIUFmb0JS5W3Q7K3CoK3aU/imIXvl0z0iMcZd2NAbSQAWxFMqP1+T9Nl8lo7l+l
	 RR+qdrbs5jOrkydJ1+oJhtQibGO20QIIMIeugTiDxwJLL0+K2m3XbzSW3ow0usFdeEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=gdy5dHI9;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED80D606A31A;
	Fri, 11 Dec 2026 12:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED80D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=gdy5dHI9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=cj1eaz0sD84LOBWPlojSNKWZ6dhjSE/b8tW8S9lMlro=; 
	b=gdy5dHI9ycpv0Adp4u2aXoARD45asN04jBLgdXPAm4DlsPt8hQsRwsFmMuDY6a7V513ydBr77gO
	j/q3/baDK/efi+JOjUGTekY0JzWtfpVRSwgkClac4rHV57cLdCiFqf6RFR+Szdf6Tr7iubk+L84rA
	Yz47W/LKuVNyDm/e7WxHQTk2YSZ9Lz0d8rxvxvPYtOpoo448B9vnGEUBlFXB+tGxMmOr07d15D7I+
	azJCksfX8lRfHeRuAFUmBXMaLRzGqBL4MLu3Sie6zaZbQaQCu+0AsSnFwXv+7LsGGGRSQad+ACrCf
	q2nJLj8Mz5yJT/OBNGwjyV8XEh93jM0VfXRQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzcP-000000082oE-3I2y;
	Fri, 11 Dec 2026 20:20:58 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:20:57 +0800
Date: Fri, 11 Dec 2026 20:20:57 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Dan Carpenter <dan@pereq.eu>
Cc: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	"David S. Miller" <davem@davemloft.net>,
	Vivek Goyal <vgoyal@redhat.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org
Subject: Re: [PATCH] pkcs7: Reject signed attributes with an indefinite length
Message-ID: <axvqqcXi10BQ1Fca@gondor.apana.org.au>
References: <20261202-signed_attr-v1-1-f66cc2a3ea6b@pereq.eu>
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
In-Reply-To: <20261202-signed_attr-v1-1-f66cc2a3ea6b@pereq.eu>

On Wed, Dec 02, 2026 at 04:09:23PM +0300, Dan Carpenter wrote:
> RFC 5652 section 5.3 requires the signed attributes to be DER encoded,
> so refuse signed attributes with an indefinite length instead of
> digesting them.
> 
> Indefinite length attributes always fail in practice anyway since the
> length of the attributes is included in the signed bytes.  Also the
> kernel truncates away the 00 00 end-of-contents octets.
> 
> This patch is about correctness.  It doesn't affect real life.
> 
> Fixes: 2e3fadbf730f ("PKCS#7: Implement a parser [RFC 2315]")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>  crypto/asymmetric_keys/pkcs7_parser.c | 6 ++++++
>  1 file changed, 6 insertions(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
