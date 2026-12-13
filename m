Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141961;
	b=QY6ymhM2N68SVSR9ppbqFbgyYnDlEzjQ1hUpa+Bc/eV4uTDKu4I/iVDfkxGmuk0Z0ILB
	 oyRyZ6FxoJB2vErJSzhboiQZX1SmD9qVozGHlcw0VQMxmU2akFMu/ZHvSK5mWxXpDApaD
	 ywqsLik/+7HXydP84KV+ejPbzyzFHcu06wSCvjRJwbyKPb2ApLGWk9Vo4a59JYwyQrVr7
	 NzQD66HUHIdWXrqHETDQZvoWmqRsZJfwntcxk6NDCwKfUc4qHN6rNf9BjoBQpavSFgzV3
	 R6tzJEBnA2h47O6EN4sre9Zh5lBqCMk1zfzmAVJWZKGz3UqtjPCZAgO7VUr6ti4q25g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141961;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=5/r9dxQknuNfYbNykifllhcrU92c4Ob5ZhSnDIiS5OA=;
	b=s1XdKJtSi7xep3LfKHChKD96lVe8ATOoLk12tDTVnUBNdf8bIiCHOC/Ubk93ELCNU7Du
	 AYHRxlmJ5hsWxhgZKrCVp+JB7VbosxQPg9c0ebm3g/xUGPAGwkrJ4utIRGNtDmiai7Xup
	 AuwbwLgWhQ92WYjxvUZU2OVkzg1xfiNo6heGHcgFVGO+K27il0Qr6gc75JlE1sjYg8GYS
	 FNLbKjwQ9dlsqPU8rcXZ+HP+2gBZEwlwPlnMQuIOjIDJ5cR2/551fIZ7X4RhIeFrzrx/l
	 EeyAIjVIf+dPkek3Ph9vT9jtOpvQeqdn7PRzWH3iNTiRecxqieVb7gUxvyRcc8Hr5eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SuJO87yW;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08150606A31D
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 06:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08150606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SuJO87yW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=5/
	r9dxQknuNfYbNykifllhcrU92c4Ob5ZhSnDIiS5OA=; b=SuJO87yW4epagu05x4
	+TyzldweH8YfdAYZxytVzGgm5iI+0FpodFUTDseLae9AN3Qav7vzNH4jHQNKjVdw
	dAPvhNudnU96P9TXOIB4rFrKSQ4qYpem1eRyHXkJA2MaYwnc1HooGV4LAHHPWNWm
	PGFykYFt6O7wzLJn5PHe8+x4Q=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgB3_uWvNR5rjjNSKQ--.9315S2;
	Sun, 13 Dec 2026 14:05:35 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: horia.geanta@nxp.com,
	pankaj.gupta@nxp.com,
	sahil.malhotra@nxp.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	vakul.garg@nxp.com,
	alexandru.porosanu@nxp.com
Cc: linux-crypto@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] crypto: caam/qi - Destroy the response FQ if qman_init_fq() fails
Date: Sun, 13 Dec 2026 14:05:33 +0800
Message-Id: <20261213060533.950002-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PCgvCgB3_uWvNR5rjjNSKQ--.9315S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtr4rGr1UWF4UurWkKFyxAFb_yoWDXrX_uF
	yUXrZ7WF15Cw4vv3WDJrZ5XrZxua9Iqan3Grs3Kry3J343AFWjqF92vF92vr1rur48Xr9F
	9a4jqw4FyrnrujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xRMlksDUUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RDbe2seNbDkXAAA3V

If qman_init_fq() fails, alloc_rsp_fq_cpu() frees the response FQ
without calling qman_destroy_fq(). This leaks the FQID and leaves a
pointer to the freed FQ in the QMan FQ table.

Call qman_destroy_fq() before kfree() as done in create_caam_req_fq().

Found it by a self-developed static analysis tool and compile-test passed.

Fixes: 67c2315def06 ("crypto: caam - add Queue Interface (QI) backend support")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/crypto/caam/qi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/caam/qi.c b/drivers/crypto/caam/qi.c
index c4bfe8e4aa2c..5a4488020f48 100644
--- a/drivers/crypto/caam/qi.c
+++ b/drivers/crypto/caam/qi.c
@@ -648,6 +648,7 @@ static int alloc_rsp_fq_cpu(struct device *qidev, unsigned int cpu)
 	ret = qman_init_fq(fq, QMAN_INITFQ_FLAG_SCHED, &opts);
 	if (ret) {
 		dev_err(qidev, "Rsp FQ init failed\n");
+		qman_destroy_fq(fq);
 		kfree(fq);
 		return -ENODEV;
 	}
-- 
2.25.1

