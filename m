Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364079;
	b=Ft1zfyl4qtq+Ri7sd/EKpvZptpUj6uPbOs9T7kBRRDW23epPLhGlWa4Iy/ucrTs3tSme
	 m6mc2QpRcOmPiUEqvy7wnD/f3JtjVSRRekeRAMshO9gu8KBDcKZ2TYaLOBHnYoeVW+uFQ
	 lKI+RrUecNmG8PawRZS+/dlLcDufG0fZsXujgqJQX0CL6RlmApC3Utbk0ATIL6Ss2/xDo
	 gfm6iEcH5LarUoNgI0Qqyza6HvkmN6C24TSUDS61WDJ8GjVhYMWaFCSW+9VAPiGtqcdof
	 xzlzGWVlH2Ts3R9Xwo+rPqQcoIuUOU3H0uuVjFsVgKcqQ9a0sELtTtxA1YRaDkqPgtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364079;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TStfMIjxtk6AhcqAR+oJpOcbJz6/fVR3PXMj2Uugu+g=;
	b=Nu1STJudM9e6WA6TRWvcRqVW8JtwQktmWCrDaKAG3/QhXlAML8OHfmM1ZrKTcdF0bC2i
	 5N1rauzCAST5iWn3nPc9ABEkT9pkfVtT6SFBq+BI2sDR1HAb12ViKtfx0h2sBLA8S7XGd
	 iNcYBbUeTIjciPmsQ+aylvC5UoEQQbPoB8e9A9JVqTzcYUq8hygFwWmKrw05d/9kOMg5Q
	 uSnohxmt/LfTaS5zmbgt3PbFnzba9LveciKPUaItj+QFUar+6uz03Yyo/Cy7AEy3Lx1wH
	 Cy0blB4N14rpQJlAviGCjl1gFescAjt2OOdPXpA0itbFfwcWQU5+psQEihnG3LTB2gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=psGRYoSO;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFCD606A322;
	Fri,  4 Dec 2026 06:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFFCD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=psGRYoSO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=TStfMIjxtk6AhcqAR+oJpOcbJz6/fVR3PXMj2Uugu+g=; 
	b=psGRYoSOm3l56H0gjcCvyO2MEW157w2vLqrIfug1GS9ajuRt5S5XhEka2wTEeAXfHzQaoeaeplN
	/moZxiD5bGQHbRQdQZj7fUI8xdcEqoQbh+gD8RwqZ6KcYBvHMGwwknxtUgZcfQyWgdGEVAPfutnjP
	j+TQaygngqjEgEIU8f499L2Ldo0RBN0sEIrLVnQXcnaYyy+31vXuuZC1RT9s9KecenBEuV0zlTs95
	E/Y0Z3HDIFIk/+bJK+D+ebisZYuEI7u7XjrWPVVzWzrvHFg9a1FC6f7n3zW6JDt7sWOKX8dHqLgF2
	ecwz5N2ZfQ8LV6wqnJ81gizf1IkgOgwaJMrQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xZMM5-00000005F12-471s;
	Fri, 04 Dec 2026 14:01:15 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 04 Dec 2026 14:01:13 +0800
Date: Fri, 4 Dec 2026 14:01:13 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Glymur support
Message-ID: <axJXKRYm4baQVdRF@gondor.apana.org.au>
References: <20261118-glymur_ufs_ice-v2-0-7ef4556eea15@oss.qualcomm.com>
 <20261118-glymur_ufs_ice-v2-1-7ef4556eea15@oss.qualcomm.com>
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
In-Reply-To: <20261118-glymur_ufs_ice-v2-1-7ef4556eea15@oss.qualcomm.com>

On Wed, Nov 18, 2026 at 05:08:53PM +0800, Wenjia Zhang wrote:
> Document the compatible string for the Inline Crypto Engine (ICE)
> found on the Qualcomm Glymur SoC.
> 
> Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
>  1 file changed, 1 insertion(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
