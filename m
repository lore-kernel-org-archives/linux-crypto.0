Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611451;
	b=gchReLsRFiRykP7tfrZTpGrY5XE5ksCUU4e/d9KWjaczFUDypfjWbs40z6DzGZN2+6ba
	 ENpPMy1KvkL+8BZ+ty4nulIyxtA+0Ax/U3NjiZc6Q6GFo0tF4zqjt4SDGuWHFhbIXUq2t
	 Piho917x1E6P2aK/OHAvtCa0lNAlP7bhWH0hvyDd9Zr0vrDOMFxgKfApNmwE7QrP7lmOr
	 2r3VyBrhj0++Ee5TIoAbUymheHqFwjZcxWyGLmFaVLeD1IWSiO1G6yO5tV/ARwCYRBdrC
	 UnCI6DGiMCdfTKoWRx4ZQ7xbX/CS/kCVB2HlXOZXz5FdpWIY/L1FKTsnskonFws05oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611451;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Qp7tuuqEhgfjYKKSif41e/F9LQkEcPvU43Zj4ticNMQ=;
	b=MyRymKsqAOEXvddJDWkzAZg6pNfJhPlUOUKP3SX5LSh/45/IAQJ1pcmCUzVrUus0d6DL
	 NFKGjtZoO9ZGKt98L8mVV0/wCl2EiMf2XEqCuUWqtuwasHMDpz+K9gDIdEEKtoeKkS+qi
	 GJQR7mNyE5/hE7FTeKMWpxZj9dxQoG9P44zm2BJzGtB9tqo8r4BPG30g26wtZFNzY1NtF
	 NAjPYeRoc3VpzHzKQCPVz94ZOvCR2SbmgoLDcSDrm4RB9hr6/YgCUYiASKT3XcPzIbQTE
	 lBKOrLZcrNRKAFjv2ei6fPGks6lVux8E19GzlraaazbV4MHDsDBz3+qcgBajqvoQh2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=PgCpnjly;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B7A606A31F;
	Mon,  7 Dec 2026 02:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=PgCpnjly
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=Qp7tuuqEhgfjYKKSif41e/F9LQkEcPvU43Zj4ticNMQ=; 
	b=PgCpnjlyDQ2yHlRFRMtrxSp9KVf0iEi6rW0SH49QhvjW5YcsFUm2L54cn0z4G+Q6tl4Ssp9I0V4
	T5rKlb7TfDA4fLGIMN8kk4h0hkCmimMnscVIRApBQ1czmlGqWI5huGDsjUclFlZGggVHfLuqeumnT
	VjU8oLuAoAo57YZltnU/+JqYUebF6p9p+zpW6L2LRiVMtLebT7PRxK7kAk4wGYJE7MVxboYf2X/DN
	hxx5WVMizhvuBY5KRTnNnWlQs0HGHrGYSssPHFI8mECjRZsbtkY9B3Uywl9HmDs2D7HehxDsoki/H
	uP4I4adVaz/t8JmnGE7O0+UHysubQlEGR1rA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xaOhz-00000006835-1vq4;
	Mon, 07 Dec 2026 10:44:08 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 07 Dec 2026 10:44:07 +0800
Date: Mon, 7 Dec 2026 10:44:07 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: me@fromdisposition.org
Cc: Abel Vesa <abelvesa@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add SM8350
Message-ID: <axYdd5qw-fWvrFYa@gondor.apana.org.au>
References: <20261127-b4-sm8350-ice-v3-0-39c5b4f562cd@fromdisposition.org>
 <20261127-b4-sm8350-ice-v3-1-39c5b4f562cd@fromdisposition.org>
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
In-Reply-To: <20261127-b4-sm8350-ice-v3-1-39c5b4f562cd@fromdisposition.org>

On Fri, Nov 27, 2026 at 03:24:25PM +0000, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> SM8350's UFS host has an inline crypto engine, version 3.2.0, with a
> hardware key manager behind it, clocked by the UFS ICE core and AHB
> clocks and powered by the UFS PHY GDSC. Document the compatible. Being a
> new SoC, it stays off the legacy single-clock list, so both clocks and
> the power domain are required.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
> ---
>  Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
>  1 file changed, 1 insertion(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
