Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514252;
	b=qbR6HWUq+PDRycU7ODR5RokMZnGthO7MdRvbQrvDumynwSEelLtlo/RbpA3ssi7qj+/L
	 ppxGI+1VedaQlFDeWTnIHVa9BQAiK1VFzrfJLH8rv6uuTQEWZqFR5843uK3zGJJ1pg8N+
	 iA0DsKayjF3rtc03A7mJX0eKtunovWRSAQPmaLYlJ07G9k5q31020d7YNaUHZdbcbTWnn
	 Rf0qE+kmf0KNm1wSadS5mIvTDSIgRddpYuuwBmXBFyDoqJvW6fsTsLSqoAuLoPFk9wyuY
	 j8GoTzd0Q3aI1xUeOgFMjLu/1M1uhKaeyuEDTergRmUOyP8vj+kMT9iRPdgzhutt7BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514252;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=T82wKBOftkvKHhyz68vRVPhZkNmx8f9F/v7eAmikVC0=;
	b=lxm8DTSwqKfa6k+VRcb4aYRYc7tAh7FBNNPIKf+gg1ZhvfqVBdrKK5sAAALGKgxDsRn9
	 XDFtOCabzVMMWDb0xsoghP/agFPc8+JJyaBt/0bWshlzd7MZX356YHY5jI3s/IGr7Goeb
	 A/J9Lmmf2u7E6Qnwydq6LqKxvAi4cR4bhf34XWat2rs6X3xFIrHDw5VfeotWra9Sjih+8
	 xhAZbzw0vKU9nhmgCzMGcM70SITAJIEv7jZ54WoF9ImxEHYS2vs/J8hMUMQF+VQTHb296
	 1NI282tirv5HMrkV/KtGheyFUVRzR2owaNuqeAXOCn0EUB0aQ0Zwhds+WRwuzU3HG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC15606A333;
	Thu, 17 Dec 2026 13:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC15606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 0f8a1b6cfa1e11f19a56ed5b684f684d-20261217
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NAME, IP_UNTRUSTED, SRC_UNTRUSTED, IP_UNFAMILIAR, SRC_UNFAMILIAR
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, UD_TRUSTED, CIE_BAD, CIE_GOOD_SPF
	CIE_UNKNOWN, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_T1
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:7d9d4f45-8825-4e93-ac2d-780f56266f14,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:7d9d4f45-8825-4e93-ac2d-780f56266f14,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:9270bfdd5644fbc8d2c88fd8e70d9b6c,BulkI
	D:2612172130492BGDSQL8,BulkQuantity:0,SF:17|19|38|66|78|81|82|102|127|153|
	850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:ni
	l,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,
	BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0f8a1b6cfa1e11f19a56ed5b684f684d-20261217
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.123.78)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 814846275; Thu, 17 Dec 2026 21:30:44 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Guicai Ma <maguicai@kylinos.cn>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] crypto: af_alg - wake peer before sleeping in sendmsg and recvmsg
Date: Thu, 17 Dec 2026 08:30:40 -0500
Message-ID: <20261217133040.2983234-3-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217133040.2983234-1-maguicai@kylinos.cn>
References: <20261217133040.2983234-1-maguicai@kylinos.cn>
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

af_alg_sendmsg() only calls af_alg_data_wakeup() on exit, and
skcipher_recvmsg() and aead_recvmsg() only call af_alg_wmem_wakeup()
after exiting their receive loops.  When either side blocks mid-loop,
the peer is not woken:

1. If a reader is already sleeping in af_alg_wait_for_data() and a
   blocking sendmsg() larger than sk_sndbuf fills the send buffer and
   sleeps in af_alg_wait_for_wmem(), the reader is never woken.
2. If sendmsg() is sleeping in af_alg_wait_for_wmem() and a blocking
   recvmsg() drains ctx->tsgl_list while msg_data_left(msg) is still
   non-zero, the receive loop enters af_alg_wait_for_data() without
   reaching af_alg_wmem_wakeup(), leaving the sender asleep.

Wake the peer in both wait functions, after the MSG_DONTWAIT check:
af_alg_wait_for_wmem() calls af_alg_data_wakeup(), and
af_alg_wait_for_data() calls af_alg_wmem_wakeup().
af_alg_wait_for_wmem() takes min for the data wakeup, and
af_alg_data_wakeup() moves above it to avoid a forward declaration.
Both wakeups run with the socket lock held, before the task is added to
the wait queue, so a task cannot wake itself.

Fixes: 2d97591ef43d ("crypto: af_alg - consolidation of duplicate code")
Cc: stable@vger.kernel.org
Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
---
v2:
- Rebased on patch 1; no functional change.
- v1: https://lore.kernel.org/r/20261207133609.1453470-3-maguicai@kylinos.cn

 crypto/af_alg.c | 60 +++++++++++++++++++++++++++----------------------
 1 file changed, 33 insertions(+), 27 deletions(-)

diff --git a/crypto/af_alg.c b/crypto/af_alg.c
index a5be6b79148d3..10b4b6d17255d 100644
--- a/crypto/af_alg.c
+++ b/crypto/af_alg.c
@@ -829,14 +829,41 @@ static void af_alg_free_areq_sgls(struct af_alg_async_req *areq)
 	}
 }
 
+/**
+ * af_alg_data_wakeup - wakeup caller when new data can be sent to kernel
+ *
+ * @sk: socket of connection to user space
+ * @min: minimum request size if partial requests are allowed
+ */
+static void af_alg_data_wakeup(struct sock *sk, unsigned int min)
+{
+	struct alg_sock *ask = alg_sk(sk);
+	struct af_alg_ctx *ctx = ask->private;
+	struct socket_wq *wq;
+
+	if (!af_alg_data_ready(ctx, min))
+		return;
+
+	rcu_read_lock();
+	wq = rcu_dereference(sk->sk_wq);
+	if (skwq_has_sleeper(wq))
+		wake_up_interruptible_sync_poll(&wq->wait, EPOLLOUT |
+							   EPOLLRDNORM |
+							   EPOLLRDBAND);
+	sk_wake_async_rcu(sk, SOCK_WAKE_SPACE, POLL_OUT);
+	rcu_read_unlock();
+}
+
 /**
  * af_alg_wait_for_wmem - wait for availability of writable memory
  *
  * @sk: socket of connection to user space
  * @flags: If MSG_DONTWAIT is set, then only report if function would sleep
+ * @min: minimum request size if partial requests are allowed
  * Return: 0 when writable memory is available, < 0 upon error
  */
-static int af_alg_wait_for_wmem(struct sock *sk, unsigned int flags)
+static int af_alg_wait_for_wmem(struct sock *sk, unsigned int flags,
+				unsigned int min)
 {
 	DEFINE_WAIT_FUNC(wait, woken_wake_function);
 	int err = -ERESTARTSYS;
@@ -845,6 +872,8 @@ static int af_alg_wait_for_wmem(struct sock *sk, unsigned int flags)
 	if (flags & MSG_DONTWAIT)
 		return -EAGAIN;
 
+	af_alg_data_wakeup(sk, min);
+
 	sk_set_bit(SOCKWQ_ASYNC_NOSPACE, sk);
 
 	add_wait_queue(sk_sleep(sk), &wait);
@@ -904,6 +933,8 @@ int af_alg_wait_for_data(struct sock *sk, unsigned flags, unsigned min)
 	if (flags & MSG_DONTWAIT)
 		return -EAGAIN;
 
+	af_alg_wmem_wakeup(sk);
+
 	sk_set_bit(SOCKWQ_ASYNC_WAITDATA, sk);
 
 	add_wait_queue(sk_sleep(sk), &wait);
@@ -926,31 +957,6 @@ int af_alg_wait_for_data(struct sock *sk, unsigned flags, unsigned min)
 }
 EXPORT_SYMBOL_GPL(af_alg_wait_for_data);
 
-/**
- * af_alg_data_wakeup - wakeup caller when new data can be sent to kernel
- *
- * @sk: socket of connection to user space
- * @min: minimum request size if partial requests are allowed
- */
-static void af_alg_data_wakeup(struct sock *sk, unsigned int min)
-{
-	struct alg_sock *ask = alg_sk(sk);
-	struct af_alg_ctx *ctx = ask->private;
-	struct socket_wq *wq;
-
-	if (!af_alg_data_ready(ctx, min))
-		return;
-
-	rcu_read_lock();
-	wq = rcu_dereference(sk->sk_wq);
-	if (skwq_has_sleeper(wq))
-		wake_up_interruptible_sync_poll(&wq->wait, EPOLLOUT |
-							   EPOLLRDNORM |
-							   EPOLLRDBAND);
-	sk_wake_async_rcu(sk, SOCK_WAKE_SPACE, POLL_OUT);
-	rcu_read_unlock();
-}
-
 /**
  * af_alg_sendmsg - implementation of sendmsg system call handler
  *
@@ -1063,7 +1069,7 @@ int af_alg_sendmsg(struct socket *sock, struct msghdr *msg, size_t size,
 		if (!af_alg_writable(sk)) {
 			if (copied)
 				ctx->more = true;
-			err = af_alg_wait_for_wmem(sk, msg->msg_flags);
+			err = af_alg_wait_for_wmem(sk, msg->msg_flags, min);
 			if (err)
 				goto unlock;
 		}
-- 
2.47.3

