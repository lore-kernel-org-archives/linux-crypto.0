Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359724;
	b=k/u/FlYMNTWY/8BG7jyA9lzZwK/auYrHYxzXTtRsNsEaw+BFGhmafsikjkh104bgA7k7
	 YmpuohGV5puRKIFyzBfQAnWrwfshXsl4pWcpaw93Ysvz7h/D1CVGK4y6jxGEV9ccKaNFl
	 WkE8mylHfMkx39rZ8f3S/KB3Kyfp4WbDkCLC0GXM5W8QxzfktZcQOddj5I9YiPWkbN5rC
	 iDqVGbeSPP/6slD8f1y5X03MFku+Kb4vYmGp+/ULaq4jZMCPOqBafhq3OI51LaUSt/AhP
	 gz9ZRY53VkIvjPZPGK9R21YdCj4silpLbvChkiipm7++seizbhGkwEH73Xb4LCFvRnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359724;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=NopAUEwoQRrR9QaOhaq+o5CytyeaOPzmsdkeFgMAiSE=;
	b=0Tq0xoWiU3N2sG97GEzYHiP2BAeMZ1y4/r08Hqpd5mOYVw2ZY8bcWy5QJVvzspi661ql
	 O1xayGpr/eLwVA1EnH4e2mhRCW0jRPcG13QratQqpU34uBgypaLn9gSchYlHaRLGBaFtK
	 BSuApn81TRl5eUVECXmAzQ9jBo4j0+egw6FMrQBDVg/SL84DvTgIEurKPraScFkgbbOkP
	 HWcaKmLRGFiT/kSmyax6U5vnX8cebZMvKnwJ95+1QnLDEG387Gw9HzWxFIUHribCiYcfE
	 D3gxBSyIyy0sbOoa4wAvTqQuq7d7nYx/ur733LqpJ2bbUQ0Fd8Rd0rtZx7yTEb2RMwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=nUiZ7+oM;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7D4606A31D
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 18:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=nUiZ7+oM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=No
	pAUEwoQRrR9QaOhaq+o5CytyeaOPzmsdkeFgMAiSE=; b=nUiZ7+oMoYfavWmliZ
	1XudeB1pnsdxckyfzKSb74P+1HkjUkmDMf1vJx3vaaPBe2JT3ctBfwPKXB5GoN9A
	Md2tsNLY2sO3UqQmmbNBzyplLimILtYAWgou9IL+jBrAybLBsvu5uYvOazRIVoFQ
	bvyAnwtfMFeRwoQx8Uld2oEok=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3N6hOiCFre4RjFQ--.59689S2;
	Wed, 16 Dec 2026 02:34:55 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Stephan Mueller <smueller@chronox.de>,
	linux-crypto@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: Re: [PATCH] crypto: af_alg - initialize first_rsgl table in af_alg_alloc_areq()
Date: Wed, 16 Dec 2026 02:34:48 +0800
Message-Id: <20261215183448.2339802-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211164611.186502-1-pointerliu@126.com>
References: <20261211164611.186502-1-pointerliu@126.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3N6hOiCFre4RjFQ--.59689S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRpyxiUUUUU
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlw9Y32shiE9ZYAAA3r

On Sat, 12 Dec 2026 00:46:11 +0800, Zizhen Liu wrote:
> Initialize areq->first_rsgl.sgl.sgl with sg_init_table(..., 1) in
> af_alg_alloc_areq() to match the empty areq->tsgl initialization;
> af_alg_get_rsgl() reinitializes the table to ALG_MAX_PAGES whenever
> output buffers are extracted.

Self-NAK: please drop this patch. On re-review, there is no reachable
in-tree path on current mainline. A false positive in my local test.

Sorry for the noise,
Zizhen Liu

