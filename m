Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798177107;
	b=JK66dz+nD9RhE327L4YUQuvb48zd7cHADUq6ibzdQ+vKiUcyD7/R/cak3mBbZv7/PniB
	 TSvie8s3Hg+1j0faJGjiztWIyBNqcjjC8c4wJdet5j+3bKeaAnpwPN53y2LSnu9T6Q5x9
	 ojsE6aZmgBXNvF3fpmntp59zuhawBdyPn/4Paco2Lfx7wcbHo2e7z5B2N+Q9ir9G/g8iV
	 hX0clegeI0XztnOREaeNbUmFx4p14Npb6ivQ1oHXW4XB7D25ZR3a3cISFFL70ko1mlVnf
	 3zYPvLQaOmucPj57kz9k7yi26hoNv2T5UuHJtH00tuyGOisSLkyWOWn37hABe1YKv6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798177107;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=3eD7oxqMvhV2o9GDCuPoYQbL4DFMf3dmzJm9AtIYfuE=;
	b=yxjFP2a6gHMtZJPVKAZnT0HzgoyYr7FsHpbzDk73ohSQqckZtHFAP6ewftaDRrkhnWwI
	 Qa5svNVpXzjgu/nkLEtB4K49mcxWUsFlWp2gWjbg41CsBOZ9LOrjD8Ww8BT++B/C5vbQ+
	 FyZbPjPvgXZ/8WUTPkc8xlOLuoMmJRsZuWZuOTY1Fl4IWBAP/RWkGZhqAg8lWm8Ft+gZM
	 5rbwMQGS+C/pwFdvFE2wRdZP6X8h5oYTMjTqNWCFlGLP9I/S54K72XZui1qvNjDijxzFl
	 l7fZW63jSzrl/M/nTeaTGJ0zZB72LNQPxM00fITgd34fQU4ht0I546QvZyWiIXrfxmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b="T7mb/N/2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458B0606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 05:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 458B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=T7mb/N/2
ARC-Seal: i=1; a=rsa-sha256; t=1798177095; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Vp2Vkoqv/IavwWeoroNE2zFuhKw6DU256wcZDNTRPo3DA953uw2xFtFBXnouze4Fv09lIRhWmoMVQ5iPZvo7d5ng/vQdLVo8Od5+vj+C351mZ0Iz6mhfBTFHl416r3T+cJlJKZWn5cEwPsYq9olROvitk8wH4pRKbeVJRCEEMGs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798177095; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=3eD7oxqMvhV2o9GDCuPoYQbL4DFMf3dmzJm9AtIYfuE=; 
	b=Wti9iMhCwNA1/i/pDYChPo/mo9l3aPNQ0eP2CGbZlK5A+vH/Fu/ObnbgtWZtrOGwECFrkB56P+CbO7ZFGLHOwTs7OV9fEZoMzI9jmTrFElsswyb/V0tDrfqLlWXRn2tttHoudKrIKjC7l9wXy3Cyaw8KKcMhFXY8UBuc4QX1Leo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=T7mb/N/20LfEixCFCNHYkiHaVd3k8jm3nYpgyIgRn4PAqXJ02XzVwY5aTmVj0P2XWBeSNl1rMAVGKjKTUObWHcd02JTcHnH/bijH/Rs5tlezs7/OJAw8svG6pSsirem3o45ny7wJSiUYBsrQSSsVM/C4AXOe8FNyJ2X6vuqCnxQ=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=3eD7oxqMvhV2o9GDCuPoYQbL4DFMf3dmzJm9AtIYfuE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798177091876734.9761739502688;
	Thu, 24 Dec 2026 21:38:11 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>
Subject: Re: [PATCH 4/6] crypto: skcipher - Remove dependency on CRYPTO_ECB
Date: Thu, 24 Dec 2026 21:38:06 -0800
Message-ID: <20261225053806.30543-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261225052823.GA592378@sol>
References: <20261223230218.34649-1-ebiggers@kernel.org> <20261223230218.34649-5-ebiggers@kernel.org> <20261225040850.29649-4-laveeshb@laveeshbansal.com> <20261225052823.GA592378@sol>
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
X-ZohoMailClient: External

On Thu, Dec 24, 2026 at 09:28:23PM -0800, Eric Biggers wrote:
> All 6 of those were also missing the selection even before commit
> 845346841b77 ("crypto: skcipher - Add dependency on ecb"), and 4 are
> missing other selections too.
[...]
> That leaves just the drivers/crypto/ ones, which don't really matter,
> especially when they never worked in the first place and are missing
> other selections too.  If I resend this patchset I'll add on the
> selections there, but I wouldn't consider it essential.

Makes sense. I had noticed they were missing it before but wasn't sure
how much that mattered. Thanks for explaining.

Reviewed-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com> # arm64

Thanks
Laveesh
