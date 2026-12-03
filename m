Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263674;
	b=KUSRzBb6DbrOYo82O5vQudkKVUuCq+h9rUAUKfRHHmZOJENTmK/51LjXd5ElsMcNBc6u
	 QXjH1WWoplZJdIlljE0ffFRgvp7XneSuhlaGQsAb4AQN5DeEz779uwPzNZJyxV5rgUNm/
	 CyBEHPnsHUryTCCKFOo2ITm/NYfdSAS/r2yLlTwVNTEslQRl0PaEAACAtRDobrKNpCo8P
	 5mB+88AJLZMjTM2xyhmTRBXm6ge8nzdcA7L2gUlgp36PB/V0HITw25iEAywmDgRpYuDL0
	 /1Dm4U9Bk4y2XWYCGMDum48FIwse9cUjC5i/bHMNVhESgdZXz4hBYNnGVldPxiX61Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mpBJGru5fVBRtFtPMWi4nWU9qwL4Q/XqWqXNwHUTQ3E=;
	b=CJte5tiXSusuofmYBk6hVzKQtDPcwFh6dNqswfJzLAzSqcEWXKBqYoXbeeI/nl4q4jwn
	 fr+FDjJ4O0N1nf4TMjHlx0xUU7ZV0SeYUwrO67tLdV5RjxgX+vhN1/mGO0mU1g/AInuFK
	 6jb0CII5BJYOeSbxhd24KXgl2bFHN05WmpCj+GZK4ICaN6A8mNaVRxzgltQCViOkoNGvT
	 jehqqQ2JFlkAc74S1P3BzM8o4FDyzGba0X1odGUjQIJ7CWaAwb1GXps/F6H990r6KdTot
	 B727eyiS7OFCUSsENwb8J9pORIYJrXGejLCgpur/fdk2FqV7Admfj+RAIBS4bkGA0xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5YhOnTO;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7E7606A322
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 02:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7E7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5YhOnTO
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0213202fdso70905375ad.3
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 18:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796263673; x=1796868473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mpBJGru5fVBRtFtPMWi4nWU9qwL4Q/XqWqXNwHUTQ3E=;
        b=c5YhOnTOicKRo/J17NlxlQEJYmOm3ZAndBc5dnsVzKubc+4gAL/8zCSwsThb32hiJa
         AK8PA4KqZ+HyA+Zjhc6h/BgKcRWqq5u9OhANAk4G3L4FM/2kESI2RVtmVWRcnAck+OSo
         CmfHgR5DgUGv4NLXdKevKlYwO7VuXVN/1o5ZYiPdtEIO3ufY8p2OfT3+lQULzUVAVyhQ
         L+KGRmMHULoZ6l2m0XFcbvsjtAdcqwGR7E9wC9I/uKIytWiz5xsLHAPI6ZmKIRArNdBu
         QV+x+GPPFhy2CvmiPSSdskwObf/4UEfbLmi2MtRFOaG9xsFOCj+hHSti8u5JJYtxaWbK
         IB+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263673; x=1796868473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mpBJGru5fVBRtFtPMWi4nWU9qwL4Q/XqWqXNwHUTQ3E=;
        b=fyZCZR+f8KFVZixPOxiePBwua+Fm+W0G/hlTISzpoGHc4ZvU8oJ3bEPQiAq4UBqsMr
         ipVpVt6X4DbBYZejhE7KPx5E0Vmiw0+vPVpZZNLcZH4OBL6vG+JJB16WfLxbAXEsDEJ8
         Lyj++6bV3MtRSw95kZ6mECZ638YarnKoKFekanf8P+x1t1SKq7MaTL3NqeOMhkWj4pdv
         y5SFHx17AkytxuG85rVaoSsXAnGQS1xPkJNmKndowb5Iu8aQJAzx0FUHNa8/yuMX5coq
         WFZKOkrP8TRZPJ3h1LGI1ZQz33pyWfcpP7Kb3ioGR4uOjtZMsOa1N2AzhV66e9JohpbB
         0thw==
X-Forwarded-Encrypted: i=1; AL+hErEwMLrlU2Nc+Ef/9foGSD8CWYyGPiCfsThBCBBzlCR/EWX9RYOkOnZpMFgPA7l6ACcaNOosdNq/2GFi+6M=@vger.kernel.org
X-Gm-Message-State: APuU4Z91XI1of3MfQkxxJyeuUoLF46o+Vqa/6B7IWrSP1gzr2MVOEbUM
	FD5jHPCfv0wkMbFKnkgTkbV8+gMh8Am1p1PH8JCdZY/OVySeVACHjQdn
X-Gm-Gg: AZFdTZe49ev+3jCfTvnQeentqpB+f4/vNuDSHtjZZZk5CYVUQ82aGuK4slmwc8KoD5q
	tn/FoCiWaWUXcHCHu14ysavvh7iNMiP02DMgiL1cYGdmKWaWiTa/7hQ8wmISLP98zraZMp82kyZ
	s2DJBmAbIerSw54/bq0NOEtFDBrRMec0jjDZvNTOCWwh3Kduu6vQajJuDprlikIKaQPMvsvNkM1
	lInVTgMkws5whjQcomx6qzO/Q4qSOPm+FrvKALba1rbupB5Ngm0748Q2Y9qMVLYxmFmECIfq2R7
	cls7rBe3DxpIZzzGYX2Bg7yxD1NNg4E0tUR8P7KFJvpM5s74MNkar7XKnsCIi4W/tYj9ab7xPLJ
	UsjaIezJ5vh3MyVQZv+Z+3zmHdORLc4Nio+7uzsbEk24hlTJ+NdoaKSMxPOlgbFDx065yvjAOTo
	FsU1rl4hy+ewV9H+zX8XlpyRNbFRt0hB8nFExSHHqKaBG90Bfb/AWoTLWt3/j6duWaMmjoCqkNJ
	gilkuaQZe7yYOEwQL765LN7fwmr79UTPKhy1OlyXEW1yWmReIeap/r9z4bm0SuSZxpULtcnjxvx
	/NI4R9FuL8PH8mnxUzBE5CSKMEVt0HFjSAFBPhAaPqHH60EpSP7dis6C1no8fIHp9z3V/Gvb/JE
	qLpTRXn7zy4QuBD4rJ9tDDwH0NCwujTrZdjc7yNELJ2ahR8d4J9A2/gk+3WNzsqXjl1w/SYX86A
	uNjpwXSwfYe1ghe/gd29F6KtA=
X-Received: by 2002:a17:902:db08:b0:2ed:790:b8f8 with SMTP id d9443c01a7336-2f03ef5a24fmr466543955ad.2.1796263673336;
        Wed, 02 Dec 2026 18:07:53 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b58fce71sm157752485ad.45.2026.12.02.18.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:07:52 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Rosen Penev <rosenp@gmail.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Arnaud Ebalard <arno@natisbad.org>,
	Russell King <rmk+kernel@arm.linux.org.uk>,
	Romain Perier <romain.perier@free-electrons.com>,
	linux-crypto@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 2/8] crypto: cesa - do not allow unbinding the device
Date: Wed,  2 Dec 2026 18:07:27 -0800
Message-ID: <20261203020733.260995-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203020733.260995-1-rosenp@gmail.com>
References: <20261203020733.260995-1-rosenp@gmail.com>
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

The algorithms are static and a transform holds a reference on the
module, not on the device. Unbinding the device through sysfs therefore
leaves every transform allocated earlier in place: crypto_unregister_*()
only stops new lookups and warns about the algorithms still in use,
while the driver drops the device pointer and devm frees the DMA pools,
the SRAM mappings and the engines. The next request on such a transform
then dereferences freed memory, and the algorithms' reference counts
are left inconsistent for a later rebind.

With the bind attributes suppressed, mv_cesa_remove() only runs when
the module is unloaded, which the transforms' module references keep
from happening while any of them exists.

Fixes: f63601fd616a ("crypto: marvell/cesa - add a new driver for Marvell's CESA")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/marvell/cesa/cesa.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/marvell/cesa/cesa.c b/drivers/crypto/marvell/cesa/cesa.c
index 9913c850a861..e2e16f6ad8e7 100644
--- a/drivers/crypto/marvell/cesa/cesa.c
+++ b/drivers/crypto/marvell/cesa/cesa.c
@@ -576,6 +576,7 @@ static struct platform_driver marvell_cesa = {
 	.driver		= {
 		.name	= "marvell-cesa",
 		.of_match_table = mv_cesa_of_match_table,
+		.suppress_bind_attrs = true,
 	},
 };
 module_platform_driver(marvell_cesa);
-- 
2.56.1

