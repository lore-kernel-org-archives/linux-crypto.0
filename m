Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732582;
	b=n6C7KeZFg9b7DQy3FqlgIusnCUOLOj6XWiNaMDxPlkwyOV1sfPhPu7RADMxVlMFmS+3c
	 Zii686WkfD5kd2apYUQE3z2FyZ3oQnCxvE7KKr/43RsDuUrSIlDVD4zvFVTlSjCRW4KjR
	 v1tqtve5Ob404o6guNFpl0J037lnMw3EhsTZXrh2VZNUDUTj7Ye+hF4ek1Y4JrkczhkFc
	 YI3ak7D94nzLTWVCKS+n8WZOsOFM3h+E3juK8QxkyE4wWFSuc+tky/naY4pp0yXOsDaWz
	 dkcT+2R7lR9+eLosNFkmOoLjofUkHSmlHvIZnYTplU+9pyMy6CewkeIW+CWQWc6rPNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732582;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mX1TYE+sfhlpbbqslf8vp6K4PuZaaROY5DuFVyxPBh8=;
	b=ywbXno6nIpxcVOUgoTyXCvn0Lqj58Bbxc4gyc2R2MOArrtPys0RRVO8yW8zHZxHOFMFo
	 CpLo7/yHsGsSJRJGrRhmjdFGi1eEtjx66Lbac5aVoyAC0f4HOiEHsrFKnz9iINY87o3H3
	 fWe7XQ3Eug6VYno0puKdTx/s4KIa05bWJiTg4Zry9XOukXWQP8Z9+hqW+ek9vhy6JO/8c
	 BXNV6y/FzhWKMyBf9mQGCxrpmhTYEPb+LuFujRwd46cXVc1ooIc37DQXvEYtQUmSxXO9R
	 QUFZmFY2kqDXb8ygTcqWLpoev2YERIUXTUnatGv2v+HsYNiHkAPKUdHsLFgnBBS0bLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=GRWtkLkS;
	arc=none smtp.remote-ip=115.124.28.98
Received: from out28-98.mail.aliyun.com (out28-98.mail.aliyun.com [115.124.28.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE2A606A32D;
	Tue,  8 Dec 2026 12:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE2A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=GRWtkLkS
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796732577; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=mX1TYE+sfhlpbbqslf8vp6K4PuZaaROY5DuFVyxPBh8=;
	b=GRWtkLkSQtxlajsksc68zpznM+5aGmUnGGR/uQFYDMO3uhEbx1JPsiuhGH0feb2DNW/b2GywX6Mdm2g/o6u80gf6jiyQnJAdstqolmOU8WR6AG4xnpDEFalIHjAG5JrmU72lBDn59Prua66ZWo/1wlBGkS22MFfkOY4pk4x5sw0=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2908075|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_social|0.206117-0.00209684-0.791787;FP=11770745566161665404|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032106048;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kJElncB_1796732576;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kJElncB_1796732576 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 20:22:57 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: herbert@gondor.apana.org.au
Cc: davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] crypto: scomp - Bound the single-page source scratch buffer
Date: Tue,  8 Dec 2026 20:22:55 +0800
Message-ID: <20261208122255.80228-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <axZEbgwaLbVkP_bQ@gondor.apana.org.au>
References: <20261128145056.78807-1-fangxy@xiaopeng.com> <20261204081833.32720-1-fangxy@xiaopeng.com> <axZEbgwaLbVkP_bQ@gondor.apana.org.au>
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

Hi Herbert,

There are existing users: hibernation supports both LZO and LZ4, and
both algorithms are registered as scomp algorithms.

In kernel/power/swap.c, hibernation uses crypto_alloc_acomp() and
provides its source through acomp_request_set_src_nondma(). The
uncompressed source can be up to UNC_SIZE (32 pages), while the
compressed source can be up to bytes_worst_compress(UNC_SIZE).

Both LZO and LZ4 use the scomp-to-acomp adapter, so an unconditional
PAGE_SIZE limit would reject valid hibernation requests regardless of
which supported compressor is selected.

These virtual sources are passed directly to the scomp algorithm and do
not use the scratch buffer. Therefore, I think the limit should remain
restricted to non-virtual sources:

	if (!src_isvirt && slen > PAGE_SIZE)
		return -ENOSYS;
