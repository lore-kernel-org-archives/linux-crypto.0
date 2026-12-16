Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450930;
	b=XO4xs5Wxka02JqiGavQloFv6OprmGTHY4JxquiEi4yjK/PeZ8W9bqKWJAAwwPELYR3Xn
	 9Ji3ggRzjc5WQ1qDIQsg2MD424zc4X09SHf+RXHbSY+wk5uphPNPAJN1rcMLF/jWYj3JY
	 7JlHYUAod246+HFH2grCjKU2pakrgKb/LaqvrneKVDr7wpju59jpBnBvwSZ4W03bUG9ZW
	 sNYg1ETZ+V7UmwyEuO5vJfTIkRMjj9zHNL42EQK4+rkBs0yl3jfSivXe2waWdruXlwuVM
	 MiqE5VGEoXp/PtUYSr1ZlkJt32t/hXYWCZAPa6n4Mh9pGb1zxR7kwUCOmLBCCMXAvjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450930;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Sjda/pzDHDeXqzitzvrXd5hkJXTC9bn/qctqJSPL5To=;
	b=nuiL8uNngf+0WPVRfKGpe6R6F4Y0/cVm3YHAsTwYTagSCyCTDTFbsQI+43cBb3+ntX0P
	 oETUptC4DDFTN2ipaxgZgNAC/DZtdKzNZd0PCN1AlMe5gIG37QRXwvz77ZCW7/jAQG3qT
	 IC5y9GMgsG2+3W/jxPRKrE2FVmTe/SRzaKw/xAfclv0L4YEZKZ0AeEbwIM6EiRJHdQkcw
	 3ejrXAmrUytykwDQjWohk6QflXvDPUziOQrW54MxZCPuFLpumHwjdZfgSE45oaCbOgkXL
	 aEVD132LvuiaY6gKvLxlCuEoPnCA0lyFmkap2vMsM+EwBoIdJZEskB8yPKTXBBy7aQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VBHlCA/Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DED2606A320;
	Wed, 16 Dec 2026 19:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBHlCA/Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394A41F00936;
	Wed, 16 Dec 2026 19:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450930;
	bh=Sjda/pzDHDeXqzitzvrXd5hkJXTC9bn/qctqJSPL5To=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VBHlCA/QUgyJRZUDYNrys4HR6TLrEPBmR5/j6ViKrChNxF/CruFVp0qbk+gdEiHOQ
	 1nyQSb43I0B1DibAtLOfZ1QCKw1JxEkyXuunJ2Wt86ySzafW5LmHTTizEPmlf/8031
	 Hpqz9yUr0JTxuhEVpgC8KdS6BxBwjn52I9MepcvePcexTitoRO2ORPVky9TU18bd9+
	 OXauWiU8AtZXJgoTLfiPmRGB0oM8TaYsiUEk4TXvnlY/QBQt3QutjoyalYfpLx3pLS
	 HsC/ccq8Ml7y0qZzqiYiK4nQ1d0OvfwUwmZ1DByK2OaQK+p7vcfk+gBWyJSAIvt52/
	 3oWzCJ/KPKd+g==
Date: Wed, 16 Dec 2026 11:55:26 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Cc: Corentin Labbe <clabbe.montjoie@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] crypto: sun8i-ce - add hmac(sha1) and hmac(sha256)
 support on H6/H616
Message-ID: <20261216195526.GD2008@quark>
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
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
In-Reply-To: <20261216-hmac-v1-0-c8228105579b@gmail.com>

On Wed, Dec 16, 2026 at 06:34:24PM +0700, Woradorn Laodhanadhaworn wrote:
> This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
> Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.

Has this been tested with any specific kernel feature, with benchmark
results showing that it actually improves performance over the existing
optimized CPU-based code?  In almost every case this style of offload
driver has actually turned out to be slower, sometimes by a lot.

Also note that SHA-1 is very outdated and rarely used anymore.

- Eric
