Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045321;
	b=EAxSQyMB+kk1o+SLRZdgPyBG4EQFvnjhdtHs/MFgJ1KzJ5SSdVEpXFNHtSLHdkyJ+nr4
	 Cee9dZnvAFRusiyxscFhavQcl6ksBVvxl1G6b2eqiERLsG+S8Nj0lNcC5TM9Dl9spS1YS
	 bnkVEkCCWTJ5QhAVZZiSByFy+GpLnjvR9hX2cxNQl+MOq5zRRLyJfmUef9umQ64aIUQgw
	 7pQRkeeFRsfvo+kH5F6m2DWiZfY/7gJzeOxVWAHhprfDacxSpBAtx03GltyKq+2o7s9Ud
	 FjWZD/AhWXr2383S5BFDL2ytW7XBHjvuHxxi1AJc1VAKGq+bmTLx9PPxvMHTJ75MfYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V1EBZAlbZdstKTK5DrZDtphBlG2s82YATsBtU4yjVy0=;
	b=2azXpSB0ySsKlIFtd1jnbVcyvB8tM4BYmRiHjEGv0i57Q8pq1Rwkd8bnT/3RY/aAQeAP
	 mS37n7oBPOjMYvpQMG5OyFQSRQkRnXKp03ZKgyIXYsBcSvtm/c//ubCHNFYAXpTcvFutS
	 nLoF9gsK5be73/4H/Hy7kR2y+ZCJbEf11K3RbMRk8ZECliOK7uxRIdQBqstliElsYBzsB
	 fMiPza9VL4RiEKr7vWiPtN0VqURQ/KCYdK3mbpDw8GNIorCAaJOSWlczEXcPPPSe4R5cQ
	 zFe/wr2X+sR8pk0XX92kdgNOi+6CPQtb4x/ZFlBVXbnFXs+WO8YAMOvjvPSUXE47pfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FURX7TJS;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B9A606A333
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 17:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B9A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FURX7TJS
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1475396eec.0
        for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 09:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045320; x=1798650120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1EBZAlbZdstKTK5DrZDtphBlG2s82YATsBtU4yjVy0=;
        b=FURX7TJS3/778Hl3CFnpaGcd8JylSH9HXufaJKc6mpPS3rahuZV5A5+wyiZkBm0QcS
         XlYx9BW3TYNSvS3P43Y7wP77XnDTQhhj8QzUJxT765SI7xVrKu9MaPmDOfTap6zl/BN5
         luBO8bnt7Z66LA+t+QlibgQKfilKM2gBpz0ibd+UohpjlJbzYpOpC8Jwz4xHO7vebir1
         XgfzKciVdm/xPmRbsm5IWCo6kNHYwk3TFMjA9PMqGfnRYbQfaEfsm2KEM1R1FshggDNt
         ZhyuZDAWXE4dG2BC/Vf0npj0BAgGif56f9cMdHMe7kuX6dE4El4z80UG49lQlYvrW1wr
         xQNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045320; x=1798650120;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1EBZAlbZdstKTK5DrZDtphBlG2s82YATsBtU4yjVy0=;
        b=HH4ToPunEJP8rOGNIuA9vTzOCmax5ShgA/cvt/Wqsc+68z8BlkgjMJXaDF6cb32Fb+
         z8NyXo77u0pd57QFh/FErdtyaVNtySbN/wXb7qN9GUl5rFs2mp4CGpT0kZlcXUtnsA10
         OcC4rY4QJeRJJ2C/JzyU2E9sjCW4uEIKeonJdaYXKT/RldnqbOZOCarVoFyzAB6t4ovt
         0gWS4H1jn/mg4yUev+m3r0kTU3BCH4TTzMtNHRwoq+lgnkdwTbMKKj0ca9XKwTpRizIa
         RLl9aQ+aRFvk0f+fLF9DHaLzwnf88O4SgOl80ipa1g1hmr/eiyuimBQ4eryUu/OspiNk
         qVFA==
X-Forwarded-Encrypted: i=1; AL+hErEWHNZFMsGmtutw+bG8nnEafaPkUCXBYp9MwIpWUXeP7I0rWNJK2Q2FBnkRteAhs9mDHs2xQNNYfzMXVJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0BEhMbbo0xTN0/lbSqCo2OixAeu1H3z1+qSTAQtdfK4kxlt2s
	3ko9Is8TdWwwcABH5Dwa1xx3QGUyyUcZyoF9u2DAy7s1UOl9LT2ZIn5auYRMx2f/QXWaZmdu
X-Gm-Gg: AZFdTZfrKQbUUv/FyPLGiKo5PVsTY7AmRmbXxEPy5TPIJAx2aFXWCA0sL5WOTAl5nHY
	w3tbxRdwl1swPdljX2njCz5LCh1kGd7Cpl564G61lQzxtFPzgqj/0SfVlEO/24IqnGZakUYRsck
	2oOQ0fLkJucq6tkESgh4chnze5r2OH6bEI2hyYJC23hKKoE9BgOh2zfl7ScK2OPVzvjoc4D4ov3
	CR02L0Hl++JX0Tbz+LWZb7W0TtIuufHy91U6QX10DfLOEC4zpE4zWQmBIatB8uPQ9iQ+oj87XIn
	9cSySqi+0vPLMnkcSyfvpAsJihpCtmtTctGEIBVQX87a6QVTaDRlZxq3fUVHLKeVYQhFT9TX3re
	O/oOwdKYhCg+oN/kob1LI0oPlJNhG+TD4RJ6k/XT5BPFs+EFIUxc650NFdRZSEGcXgNKI1bauuf
	eyIQIIM47DHHP5q5dur8TX4nVbnBs6yPa2wid5N8ysUiOHnHX3hT7ONk7rI+lFjq1KCkw5PDlkf
	B4jD47gY+eHNoTBvMFrN0fcZ0W5Q5pcEo7XxhpltQIHxyf2ZUo9r9ve/ONApAIWfKWGH0vjcowO
	dsIL/T6qiVgRyGfspBqz4R0M18ZtDCe3e8bjVs1wUx+qY7gAxbHNAwAQ4VdfzpKgWk7LoOgmE6z
	SRIQUt6b9s9QjMUo=
X-Received: by 2002:a05:7300:a947:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38b2785aaaamr9345448eec.5.1798045320101;
        Wed, 23 Dec 2026 09:02:00 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm41477480c88.9.2026.12.23.09.01.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:59 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] crypto: af_alg: reject partial skcipher requests without export state
Date: Thu, 24 Dec 2026 01:01:55 +0800
Message-ID: <20261223170155.75778-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

Partial skcipher recvmsg() requests use crypto_skcipher_export() to
save the tfm state for the next call and set CRYPTO_SKCIPHER_REQ_CONT
on import.  Algorithms such as xts(aes) using the generic lskcipher
path report statesize == 0 and use no-op export/import callbacks, so no
state is preserved while the request IV is advanced.  A subsequent
recvmsg() restarts with the wrong state and silently returns wrong data.

Return -EOPNOTSUPP for non-final requests when the algorithm has no
exportable state, before consuming any data.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 crypto/algif_skcipher.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/crypto/algif_skcipher.c b/crypto/algif_skcipher.c
index cece9cf..dcdf724 100644
--- a/crypto/algif_skcipher.c
+++ b/crypto/algif_skcipher.c
@@ -86,6 +86,9 @@ static int algif_skcipher_export(struct sock *sk, struct skcipher_request *req)
 	tfm = pask->private;
 
 	statesize = crypto_skcipher_statesize(tfm);
+	if (!statesize)
+		return -EOPNOTSUPP;
+
 	ctx->state = sock_kmalloc(sk, statesize, GFP_ATOMIC);
 	if (!ctx->state)
 		return -ENOMEM;
@@ -149,6 +152,12 @@ static int _skcipher_recvmsg(struct socket *sock, struct msghdr *msg,
 		cflags |= CRYPTO_SKCIPHER_REQ_NOTFINAL;
 	}
 
+	if ((cflags & CRYPTO_SKCIPHER_REQ_NOTFINAL) &&
+	    !crypto_skcipher_statesize(tfm)) {
+		err = -EOPNOTSUPP;
+		goto free;
+	}
+
 	/*
 	 * Create a per request TX SGL for this request which tracks the
 	 * SG entries from the global TX SGL.
-- 
2.50.1 (Apple Git-155)

