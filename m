Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199858;
	b=T768IV3Ys3aLEOkCVML6jeD+138caqBsRABhx6CHMtSs9IglCuO5UW5bWfEVGjv7lsCL
	 CUXIHUygkAK6Gj0IMp7+7KlI9O2MbvWvE5Y2NOZJfrvJe1LsqhMNace3NYDdRAaNO/5zR
	 Uty1I/LOcEzaPD/nBvA+qp/UkwAIOZcZr0K3v13OuR0oIU8nLep3muwe+kLaXAyskIq3/
	 2Rip/thI1SSWXC7RGJIEcWU0XzeaOXTR9LZCvzxzqWcG94g4cGPQ+gWdrIybMX5LuNb33
	 56mZtLeQg/aUJFhNb4Opkc2lXiZwOPS7H2ybUj9FiTg9TSFafGAhTxNpD09gh/SK4bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199858;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=DNWpOz2i9sy122cWXwlFV5Rux+HQ/JBH4XIf19Ayv1E=;
	b=ZXb8eJbiYAumnquRul+/znvNPEypIU0d07XziVPwjL9Rwu+pP0Gv0pNG6UPiGoCakPk4
	 94fZI/4YOXhfjleLlAQ6bM01XPBQjpHBpzpxTbMdpxlQobQnzzN0VmAgPHyflIfgQntrM
	 4R+UpH2QNlDWN2WkeY/BO63mucsybd0z0lCFMheAKGD1I9MtFfxew7Zs+QGm55Exq7ZCp
	 VQE4BsIUF22108+KvUIb+c7Ld9U70ClE+z8YxwlJ1NSbuJhlHw/ug3vRA2fY33Msg3SG1
	 4dMD2JkvW0bz+60wwg5gKo52yxswqJqgHCtUlTiQCjtAIQGZ3tcpGA6kGnzaYcYHnAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Aafk9d0k;
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (mail-244116.protonmail.ch [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2287D606A323
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 08:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2287D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Aafk9d0k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796199854; x=1796459054;
	bh=DNWpOz2i9sy122cWXwlFV5Rux+HQ/JBH4XIf19Ayv1E=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Aafk9d0kEvCLdiSkoGGtV3DBARhbDGUHRrJH1A19QRPPlGMDOau7fsSnV0Km6O3HV
	 rSAew+VIjoWyOtIc/49p0T1YeoS3QnwRFNAystJXtccAmNLgw+oTuQMusQFMAuAcHo
	 bt1htRaoRTSRhAVIB0xf0/gMl3O1TK2pYSxCuJ2ahSxrEufy8hDbkcSKseQ8ZU8KOn
	 UOA9D+D17hffCOUwl+vq25JT8wujlEJZnq1xs/FyV7gAKS7v1Aon+KMbNgxuNEbpvM
	 +qrlDmQoKItlMHPIh/zs9w2/N/KruUoC6HhPglHewk4JFaoN97LrCzrBPZ617bvU8i
	 rXQdWsjqAv1qA==
Date: Wed, 02 Dec 2026 08:24:08 +0000
To: Longfang Liu <liulongfang@huawei.com>, Giovanni Cabiddu <giovanni.cabiddu@intel.com>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] crypto: qat - fix missing DH public key validation
Message-ID: <20261202082337.391254-1-rc4d5a@protonmail.com>
In-Reply-To: <339b4365-d60d-2c4f-66bf-c6d1fcf4c64f@huawei.com>
References: <20261124141238.1743680-1-rc4d5a@protonmail.com> <awcjJ8/jvscOuCLl@gcabiddu-mobl.ger.corp.intel.com> <339b4365-d60d-2c4f-66bf-c6d1fcf4c64f@huawei.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 28da6d51246a7512a2cf80be348865542b08545d
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

> Yes, I also think it makes sense to make the change centrally in the
> common file, rather than duplicating it in every driver that registers
> the "dh" algorithm.

Thanks Longfang,

Acknowledged. v2 has been superseded by v3
(Message-ID: 20261125231859.1857450-1-rc4d5a@protonmail.com), which
implements Giovanni's suggestion. The range check now lives
in crypto_dh_pubkey_in_range() in crypto/dh_helper.c, and now calls into it=
.

That shared helper is its own separate patch ("crypto: dh - add
shared DH public key range check", Message-ID:
20261125231825.1857253-1-rc4d5a@protonmail.com), which v3 depends on.

Thanks for reviewing!

Ryan

