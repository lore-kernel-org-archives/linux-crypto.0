Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944963;
	b=RBQ4cft7/Yp1aCTVBbK3QLTcMJ01UA6VQF8w++4oVtFqJAyTYQmSTz3nBmumxKICvCor
	 elh/5+aiXMM8QfLvDYzV4LbyYRxl/Oqsecid5NIs+0tkfYn28LQ/ewgndMlUzqTron7Sm
	 DOxhAKukg2MUJwaY0+hWubnd7N/l8OXfsl4L9ajvjmluG8qWnPiXprq4Rv6zcejSjzNBn
	 De3hZQrnKuzN7wS09d3OivS/s/leZKMCerO1jg3ZtUxSwG+It+6Sdh40DFdb6TbyBQCLl
	 p5kK5pUAAN1DI/TZDoo3gsf08B76Dn+O2eiXjVnwdNK9rojR5SUv2iB0RGxF9hhvBew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944963;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=pCqnSsMbZFjk6Cdc7C1x3TI9vXNCEgtbMjSNXWqtu7Q=;
	b=S1MNZ4BGRF1jigWW2AONB+YsZvqfnvi7NQUj2tuGLWnSmlJMmimYAacHNvxwoGTmtRph
	 in59JOsyYY/3OfhQO0TiIsw0HcpvejBxRIxLEkcYtaEk6zo22fmBFb/552X3TqFa0NvfY
	 AVbzfVMXPmjFjK9yZZHg7ZBLKDEeiO4e2wOBPGjFkxPbGxmKq3hPuhJE9ECd9qWpVkUPs
	 Ef15EUdYZMjGi9nKMWO07whUKSG9LJswViLVnfVxQI3GssV1W8xwau+NBNBU441z4H1l+
	 c4PXctRhQkSeKQWKQuF93rjqyYtEAAMkU6/WZxhLnEEHaoe8I7pgQLKSEtpISjhEHFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=pEmQ04c6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Z/jTE3rq";
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91171606A333
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 13:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91171606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=pEmQ04c6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Z/jTE3rq
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id C89361D00118
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 08:09:21 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 08:09:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797944955;
	 x=1798031355; bh=pCqnSsMbZFjk6Cdc7C1x3TI9vXNCEgtbMjSNXWqtu7Q=; b=
	pEmQ04c6Sb+OK1ZM1PZLW4jxsriVyGCkbbaCuBjoo+vKTcoLdlFE9yBYj/5G8qZv
	KFNle/jd6Gb3F7HMgeCBgbA0dg5ZFxk7ERhF9AbbJfLU8nXjxo134din8KDiWvBs
	27pKJ700I6OOwECojPV3W0zCQpbWc0YW6t3rpMuutLT5BYcjOh8xBQcE380CSAv8
	Yw1e14/YieGnnVkUvpZzKzvmR/p9WnzmgheD3O8AN3t6TPeSospo+Wh4MR9epJp+
	7xCbg3E/keMxO40eKryPIQxC8jWWjCliWOOb+pGjzUUjThuJPH/aS1kMep1QNxZJ
	1J9M82YJG5Pe81pXPkcdJA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797944955; x=
	1798031355; bh=pCqnSsMbZFjk6Cdc7C1x3TI9vXNCEgtbMjSNXWqtu7Q=; b=Z
	/jTE3rqV9PsUJnr/GLPsBVhvzIXa2Ccg5TEEphvhbwBBzVYGo2XSaBfWUf+LGhL/
	XW4p7AiVaZ6l92vU8ztto9WXLW/49mnWqklnEmZ94DDUE4U3vFxcxxueaBmW5TDU
	nEYaAR2wmikLqjT2TViOfGrgf8q7s6QcOOU7G7CSw/OiTFbhIORYrMIAH5TgESRm
	6N+ZujFkUrXkm1fsL6i9fatCfVO8XtMP8RJm3E9P1DtG4FYeip+1vBHJ4Rw1Xltk
	ozWCJoX5Pp53e/pB0JYghihciHJ7Mtad1yNLyrxBy4QuUKVo8E/iXwxO3tv7x0W7
	EInvq3VP/krLWwhRxGiKQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797944955; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWNyeXB0b0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:LPC3JhB2NZkfATI+xCRq/SQqb8/4+O+fyk3LPDDHJOET7/T
	ld2H886F/UftSHLmcWpe1BO2GsDS0WCZ65UC4pT2upJEgsc5O3LsJFgYBM5IeCW+
	CnAMbZVvnlrXHmYpaydzcfTY1YNBSeY7qF96raEJXMIB5whTThm0Qo2REWl+eqEO
	UGvJqbzgqbvYWmiWNQBGQBcMLMsZxWmk0EDiUXSRGVctODoNlfif2fNN2+K4gdOp
	Z7HZSrTX0cqRPH7HBFa9LJOOlsRMLh4nDrq9qE6SZtMcVWyW4WOjyNICs35DPhq8
	xyC6TmJIcLauHENA76rBIdI72ZhGC5+mcGldCOA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5YNnufIuevRQAfBqqy/5xQvMedf4QdOc7XP71eVa954=:dKS1ZRvYc4uu3ASBHCmcyEfu/SP3uT4SRtcIuswR35w=;
X-ME-Sender: <xms:dHYqa9AGA9gBPtqyIFQj0eFic_bk0Qhx_2yrAZ5OjO8PxwhWIr5x7g>
    <xme:dHYqa2WatzTHDKaeTbDO-Lntd2BQiZOc2mLnbSOBTfm4obIepKgRjxZ-tnnOXKAZN
    racKloS_cRdWRQUqlz6wMYrHGmvZyrYY-uuSN6uQ-FoqkeYn40ASF4>
X-ME-Proxy-Cause: dmFkZTFWNbUdcPGjTe1gf8hr+z+OlNfWGnx92C3Wfpq6GfUmTOPpAnQ7gBP27NoSC8nN/O
    sADQLilbccXLlLy+8722iJdsqofnxxStWkvYeCBXjBklF38rwnJV9i4OuRJypz0duu6sbp
    iEaz+knA1sj6zBGs7OLqaCechX9LqR+zYwPFn7t7DqhvT8F8pdBTvIevh2mkV/Dj0CXkj3
    pPX9EIYhNi8YOe5F9XWtN0NNCd7MF1osj6SQP/oeaLbCm1VLBqAX62OPICj6SR4dSOcZIy
    RcUOXDa9s9dP+liS3lNnSTZ9ZFLjVDKQqBtMTV9mLyrEZx1ySqX5h/OdKNaSwjrUucAJPr
    ZbCk5/HYdKrDXCupMnE26OJe7grA588naiCNOQhgz/nDnPcYH9aPS0mNWwCrXrlMYRj0jG
    70Z4c2sHupFMnSrjAWbgpYvUT+ofIyBQTBiM+qaAQMCXiIkPvkrNQAP4aDE6hfS5zJNabe
    soON5m/1Yjb0Tkm7dbvDqDC7FORlbe6+0xZuM84z8LNeOoVkyzamCPdkh9UdiXYGGNXYQT
    ZqFieP5Z6fqzLW/FvaOXSjZoVy2p/WXYcIIDM3GIZL0zE9Y0T+cI2W+/4HYWwnlunp9jeI
    KEnqsMBpXoUsvkuuP2oPJeBMVOfS/hnXkFY+Nakvr7K9+Wdn4+U382L1pvEg
X-ME-Proxy: <xmx:dnYqayQwLUfPkwm6w3UF4APpbjGeRPV4njp7PZupwazkq9ED12KmWA>
    <xmx:dnYqa-R2G-ZWe3Wsjd3chLLrc8ttY7DCuyn3nR5VTLtQ0uR_5ywVPg>
    <xmx:dnYqa92BnJGzajLlzfAUt440qtBY-ylCC8a8n2_9rAHCVOQYCo4OUg>
    <xmx:dnYqawwltgfiJWqSC0dNyxYV6GlcOKRn-pp82As3Lbp7g7jcP7bt8A>
    <xmx:e3Yqa7JVGryMRCsaChoMdZBPFdjQPejSLYviQ6fdnmZkRIitn1MSPEpy>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 2E6E532A009E; Tue, 22 Dec 2026 08:09:08 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AdNYUOXBkpDo
Date: Tue, 22 Dec 2026 14:08:46 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Geert Uytterhoeven" <geert@linux-m68k.org>,
 "Frank Li" <Frank.Li@oss.nxp.com>
Cc: "Herbert Xu" <herbert@gondor.apana.org.au>,
 "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org, imx@lists.linux.dev,
 "Vinod Koul" <vkoul@kernel.org>, "Frank Li" <Frank.Li@nxp.com>,
 "Dave Jiang" <dave.jiang@intel.com>
Message-Id: <ae6d1b39-b5f4-4324-8ffd-148aead321dc@app.fastmail.com>
In-Reply-To: 
 <CAMuHMdX=PpXyeDkY6Z2XtE856S37nnW-D6i4TiG0reCvQ39bKA@mail.gmail.com>
References: <20261103-async_tx_dma-v2-0-3afc7c59362c@nxp.com>
 <20261103-async_tx_dma-v2-7-3afc7c59362c@nxp.com>
 <CAMuHMdX=PpXyeDkY6Z2XtE856S37nnW-D6i4TiG0reCvQ39bKA@mail.gmail.com>
Subject: Re: [PATCH v2 7/7] async_tx: Mark as Deprecated in Kconfig
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 22, 2026, at 12:38, Geert Uytterhoeven wrote:
> Hi Frank,
>
> On Tue, 3 Nov 2026 at 20:57, <Frank.Li@oss.nxp.com> wrote:
>> From: Frank Li <Frank.Li@nxp.com>
>>
>> The async_tx framework was introduced to support asynchronous RAID
>> memory operations and DMA offload engines that were common at the time.
>> Today, adoption is limited, most clients use DMAEngine interfaces
>> directly, and the framework's dependency-chaining and software fallback
>> features provide little value for new users.
>>
>> Maintaining async_tx adds an extra abstraction layer and ongoing
>> maintenance burden while serving a shrinking set of users. Deprecate the
>> framework and discourage new users in favor of direct DMAEngine APIs.
>>
>> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
>> Signed-off-by: Frank Li <Frank.Li@nxp.com>
>
> Thanks for your patch, which is now commit 05da8499983c6ec8 ("async_tx:
> Mark as Deprecated in Kconfig") in dmaengine/next.
>
>> --- a/crypto/async_tx/Kconfig
>> +++ b/crypto/async_tx/Kconfig
>> @@ -1,6 +1,6 @@
>>  # SPDX-License-Identifier: GPL-2.0
>>  config ASYNC_CORE
>> -       tristate
>> +       tristate "Async tx core (DEPRECATED)"
>
> As already pointed out by Eric Biggers on v1, this makes the symbol
> visible to everyone, so now everyone is asked about this deprecated
> feature when configuring their kernel?
>
> It looks like adding a dependency on its users
>
>     depends on MD_RAID456 || DM_INTEGRITY || ASYNC_RAID6_TEST
>
> instead seem to work, without complaints about depends/selects-cycles.

That still does nothing at all, since everything that might be
using the helpers keeps selecting ASYNC_{MEMCPY,XOR,PQ,RAID6_RECOV}.

I would suggest a simple revert of the patch for the moment, as it
does the opposite of what it tries to do.

I do see that the PQ and XOR features are only available in a small
number of older chips (Intel Skylake-X is from 2016, and Marvell CN91xx
is from 2020, everything else is older):

drivers/dma/bcm-sba-raid.c:	dma_cap_set(DMA_PQ, dma_dev->cap_mask);
drivers/dma/bcm-sba-raid.c:	dma_cap_set(DMA_XOR, dma_dev->cap_mask);
drivers/dma/fsl_raid.c:	dma_cap_set(DMA_PQ, dma_dev->cap_mask);
drivers/dma/fsl_raid.c:	dma_cap_set(DMA_XOR, dma_dev->cap_mask);
drivers/dma/ioat/init.c:		dma_cap_set(DMA_PQ, dma->cap_mask);
drivers/dma/ioat/init.c:		dma_cap_set(DMA_PQ_VAL, dma->cap_mask);
drivers/dma/ioat/init.c:			dma_cap_set(DMA_XOR, dma->cap_mask);
drivers/dma/ioat/init.c:		dma_cap_set(DMA_XOR_VAL, dma->cap_mask);
drivers/dma/mv_xor.c:			dma_cap_set(DMA_XOR, cap_mask);
drivers/dma/mv_xor_v2.c:	dma_cap_set(DMA_XOR, dma_dev->cap_mask);
drivers/dma/ppc4xx/adma.c:		dma_cap_set(DMA_PQ, adev->common.cap_mask);
drivers/dma/ppc4xx/adma.c:		dma_cap_set(DMA_PQ, adev->common.cap_mask);
drivers/dma/ppc4xx/adma.c:		dma_cap_set(DMA_PQ_VAL, adev->common.cap_mask);
drivers/dma/ppc4xx/adma.c:		dma_cap_set(DMA_XOR, adev->common.cap_mask);
drivers/dma/ppc4xx/adma.c:		dma_cap_set(DMA_XOR_VAL, adev->common.cap_mask);
drivers/dma/xgene-dma.c:		dma_cap_set(DMA_PQ, dma_dev->cap_mask);
drivers/dma/xgene-dma.c:		dma_cap_set(DMA_XOR, dma_dev->cap_mask);
drivers/dma/xgene-dma.c:		dma_cap_set(DMA_XOR, dma_dev->cap_mask);

What we could do in the next release is a patch that adds another
Kconfig symbol "DMA_HAS_ASYNC_TX" that is selected by those six drivers,
and make the feature available only when there is both a user and
a dma driver for it. That would mean it is still available where it
works today, but most kernels would not see it.

       Arnd
