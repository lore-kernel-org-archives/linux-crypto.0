Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745687;
	b=CKXp7q0Nkudc5F2pYA00nVq1DVVg9Y3WXGhMISYTD0sDMyKVifNaf4EyNiHnAudoPyLd
	 zK2EmWeMKSS1NgGS8Ml9G7PYUXe49ckXZV4T3N2How0ozAE2lmKNDT+fokPF26bIViseb
	 DfQINNzRUpTucnqY+65zqqaO8Ay/U7cvEJ3dBPrU0Xqrztf9F7sZE2pQvDPK06go00IMr
	 xvONkzcnfAwG25ul16JHi/lHZm9FeI1oQeBVCVkpmSDOrfp3W75E+8s3+ZJTeZWUOVA3C
	 MLYOf19TnFwlxN6azwuZTqifkovbybvlzT7NjPfebMOVDShOReHvD+2EVfNJSlB53aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=riOuP/Khg4GhvFJtgdCRD1JCYED3J7xqWV+mBif0Ui0=;
	b=OXeICQaOwnM2lt4uit8m6kkNkbE3jKJOXeoA3u5jp2j+uokbsoR4HKutTDmy/SPCl7f+
	 cHGnZprxtt8hGsJSQgjOkSY5uQihjC/RNx0OJtWYJkNWXh8VPH6aNUrRUVZkvIrycnxy3
	 IbuBp00IjFGQsnS6DIcRc3Sakg+rTFSfJ4mZZXN1Eq6F21WHxU2Of6Mj7fj++gPJuW7qv
	 iSANTbJSf51X/1gpYWHrPzUUrySpdb0dSsSdsw9xwPY6QEKTRvf1heAfA3UQme9QuBKVM
	 uIKF8W5Mi1iOwLEotOmf8TsIchO3+bkgSm88wurw2GAy4SGWr2osbEfUfm1ZDF0tMqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATiCKYqB;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5576C606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 19:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5576C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATiCKYqB
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so15582699eec.0
        for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 11:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798745686; x=1799350486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=riOuP/Khg4GhvFJtgdCRD1JCYED3J7xqWV+mBif0Ui0=;
        b=ATiCKYqBlxYPc+Mbdr97bhoynqhlCoVPKKMC4oOoRvgUcjrTwscTKneqgvhQgLM1qA
         evDL4pniukXwO0e5JS+ODs8pk9F/JKJrlLthG0AkYYtoXEl147wQQ8Hf1fs6h2y9gvJe
         zuf0Qd+Umg79at3/IhdvcwDVT8e+2aGP474JulTH3jTqjjsJ7fiYjqPrwHyvsWfCSZXF
         AuN4/dWB6BUIAFizs6lwcmSWJVeRUOaHY6Yea4aehM5EXLT6MsbuZLEl3HTmhrt0LOyj
         p9z3mIaTLCRcYFeNh5DEujSynZBSzQA2FXHRclqQ7Ai6T0huAjnGZZYK9pvFeSQ9SgHc
         19+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798745686; x=1799350486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=riOuP/Khg4GhvFJtgdCRD1JCYED3J7xqWV+mBif0Ui0=;
        b=C3HZxo5STYgBlVCJ9tDVAfvCVYE2SZnb19xI1JLaQPPJLZVvpMyIJD/h/eMDUViC+d
         KQLgbpXyYz9jbRlg740J3RYRtbFfPGFxseA47JvuNr9ge88cf8yFgV1zumIZGssasxql
         S78CPGfIownumj/T4xltyQtmM7knOo37+WfQKc6hYdAj9nTJ+8UtSwgV70kHcCyYac6K
         Gzurgj4rt0m3XeAO3n1VZpvuypfpKsa7xiCuW51R4gpTK5AdKNgmn1Y61FvxBxFTTOq/
         PqwvRGNq+y965QOeiHL5jCUyMjKtLnFVEMuWUpjIQ0INzQ2Hj/7eG3NlDrgJbO5//AzH
         A1NQ==
X-Forwarded-Encrypted: i=1; AL+hErEVDRHRrsKHWQj+KpfJMHzjC7RjtMDNQH2htkIiYKd7AVCcXCikwDBHwBhdN9Ba6iyQiayJhorcnrCpwSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo1UcPPaXVwEm5ZJ7Rwvde4Ax9pephs3uI6cAY5Giom8t+O8ZB
	8BbUyJOmqis3CThL5Z6SzPs9ObhtDG89O2l3nfFIYzG1voX0nHlHXTCQ
X-Gm-Gg: AZFdTZfHYjY6qiSkx3H4xwX7N2hmLFTnzsnE0nQxQtPgqvStTlWHZ6PxRzWNKEQN3S/
	ljoZXfhYPPSyhjKRd3t6CyiJtRH5njWli+xU9SL1TjbsowgUak0qE9tsR/zuSiG9xcVKxouSWCK
	mkrDTDVeT6Jo0Ci+DfQHGm5fnccH19FEHeJlGRmsxgkKnMwkOrXcGNIvLO5cEStha+7PDdPk77U
	hMPy/2k3hSfsglLOUhd9siMgE7ez8EdYoTsLj509m07LB/QRSnDaLI9B9Da61fS2X+Zs39Pre5n
	l9QUBenC1/7/CIpe1tGUAsfaIxz+L7I2SHpVvB/AY1oZjP6sJ/6V3wTXMXnFqc1UzMb9ZvET0D7
	Bx2AJTrc8PtWvqhqj5BYSpqJ7I89ly34ZnIyAWLxffSdoGELK9P74Kgq7/nleZFaPpKIOh478H9
	0tMikUyvMTnTh3SWUvV8t92t6VOaeeOrOTkxdi4+oSJFQtnEs5w/9Vn7GmtXOxPI3KI0RwnAaBL
	eLPD8lOTWCt1XqIDmQ3AO9rkIWOkGRH/BA62ZqZQjoA1pRR71fhjc91Qwy1pkXQCX8AoBaLdOIR
	I5zU5wNLV54xoeKDAoJU7iccoiRui7R07iUWvQ4a+Y2fDLQyrnY=
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr42472084eec.14.1798745686142;
        Thu, 31 Dec 2026 11:34:46 -0800 (PST)
Received: from raiz ([45.251.35.93])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm67206521eec.26.2026.12.31.11.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:34:45 -0800 (PST)
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: herbert@gondor.apana.org.au
Cc: davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Subject: [PATCH 1/3] crypto: Reject messages with type below CRYPTO_MSG_BASE
Date: Fri,  1 Jan 2027 01:04:22 +0530
Message-ID: <20261231193424.39466-2-raizudeen.kerneldev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231193424.39466-1-raizudeen.kerneldev@gmail.com>
References: <20261231193424.39466-1-raizudeen.kerneldev@gmail.com>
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

crypto_user_rcv_msg() only checks that nlmsg_type is not above
CRYPTO_MSG_MAX before subtracting CRYPTO_MSG_BASE and using the result
as an index into crypto_msg_min[] and crypto_dispatch[].

A type below CRYPTO_MSG_BASE therefore becomes a negative index and
reads both arrays out of bounds. Although the netlink core currently
rejects such messages because NLMSG_MIN_TYPE equals CRYPTO_MSG_BASE,
this is an implicit dependency on the two constants having the same
value.

Add a lower bound check to crypto_user_rcv_msg() to reject message types
below CRYPTO_MSG_BASE explicitly.

Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
---
 crypto/crypto_user.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/crypto_user.c b/crypto/crypto_user.c
index 08e2b4fb9bf7..cf7c5382d27c 100644
--- a/crypto/crypto_user.c
+++ b/crypto/crypto_user.c
@@ -415,7 +415,7 @@ static int crypto_user_rcv_msg(struct sk_buff *skb, struct nlmsghdr *nlh,
 	int type, err;
 
 	type = nlh->nlmsg_type;
-	if (type > CRYPTO_MSG_MAX)
+	if (type < CRYPTO_MSG_BASE || type > CRYPTO_MSG_MAX)
 		return -EINVAL;
 
 	type -= CRYPTO_MSG_BASE;
-- 
2.53.0

