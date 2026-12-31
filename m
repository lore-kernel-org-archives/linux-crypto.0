Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745691;
	b=4TNsjAeb6ivC2d4gr5y/SXDiCzhNhKNoXE3E841AW/+ySdgpTaJi4mJ5iPZLpcrKWCd7
	 8fwcyy+5wpMZTkbQteM2gOnhO7MUVLSRqh4xCt2fGPsTY5q6tr/o2l9Zh+vBmfY0taYRK
	 mB/1i1tq2SC+OTCQ+hz1rO+TUaivDD5GSCT3LKUkRodxMRFNwm0RmL/AK9hhVr8txpc+H
	 cP6uT/1nImUF20vlH9cDifA4bj1YbHX3/PQjGm6vmEvlrWvjrXXg62fXhUscfYmlrQsqv
	 D5y+JESKMyspC4YddU4c8nVZrVC9F1847PIei5ydJkfY2NBVATVOzKg1XvhMcy+2sKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dUzK6x088WMnquTFaaK4uETQg2njwQcs5psPYKcV0gw=;
	b=JzzuO6w6NaggSar2y0FL3py8nUri04R5aE8n31xA5uE9AogrkYlMyJqPlJWxeGrjfTA0
	 K5LMx4ofRd30RLsne74+CHqTvQ3opf0iApmoMUo6xHHh+o7+Gt7iCLg0b7d8qGz76xnT1
	 c94nJaHp91DZU3FY7jUOwJSS25VVY6O/Bi4Ki673GQ43mWsw52oi3jNjSD0qeTnjVMhlk
	 HQ3zAhAHKh8jeAHv2NN0+U3IJuXyVpYuwDYc24zsJfDUMzfyUInjrjXs4TjLMrjM3MBQk
	 qLbAW1+9pycy0IZH2Sn/NOFJtX7ySXHFMoTQwcOftLmhTgdKE9dWjpIxjdeSyxN0vYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4wz6T+L;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C32A606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 19:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C32A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4wz6T+L
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa42d64daso13931308eec.0
        for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 11:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798745690; x=1799350490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dUzK6x088WMnquTFaaK4uETQg2njwQcs5psPYKcV0gw=;
        b=a4wz6T+L7kejqZYK9OUFLLCZ8VbVx/iTfBe6qw3bNJW3MPkcibuy12lgPxt98i0uH2
         qe6Bf0RnxExNXncbPa5MS/m2FTZLCVdUpXCXDoYPAcduPc2WPLdjVD09YPvTErkwb9wD
         5N99pYjRgeRc3pEKCFEZJ9G9TVY6VrVa++G5aCiD9bRGqsrMZmRCXLlVslPRUbwG+TRm
         72QFDsVb4Tr2RN3F8aBbJVibF4PkZViMzpEOTKWNGOPbw7fEK9dgbzVFewr5XG54UzBF
         BJ0bbYIZ6Rec+9pegWrAu3c78EH0UUVPPBlTzR9oo39GdprnxemuIHkYyWGCqM/4Py0u
         Zv2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798745690; x=1799350490;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dUzK6x088WMnquTFaaK4uETQg2njwQcs5psPYKcV0gw=;
        b=b0s9oD1nkkqOaCG53sfkhByisFTP5dV9afonLGOpwIDu5Za95bOrzjZIebIUqKSxyF
         7IeGTlfiaWyD47hVC8LBvMxdk/sM5CM6cFHxfFxsxKVGRIXGK0ETOs00EX2Nm2qnp21g
         8Lc9D+JfPI+aGELPju05SJLVlL3ahARFj1+j5IPjWFEAWMq0Qc8F50LXmBGrsxWmEaz/
         4i368bMwdMGQThvm+qPv6JbdHmKb2ZY10AJWl5Eq6/FlzLrZlkCmgZsRP3+aS+W99cG7
         J1sNv8WCnq2ZnuX7Pn3Tm1yF5XUIsSsVd15CKKGc2aHCjnQ95FV3qwiom89AmqFvc16O
         v2yA==
X-Forwarded-Encrypted: i=1; AL+hErGu9uykVmZ6QVyzkLJi4YgmE095cGTnuHJQAtUbRimXwOrKecrGuxZOkAyymOhvZni3FoEOYi/9JP5PIO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgGzLQ2ssoYdHBzDVmfKEr24rAjinUaf6hbZcNvQpQOvdinOvy
	ZS5goWoTA9vCeUjm3OGpxO2wtoHTrdqYftFNFe66xBibAqDzs7bqxpIm
X-Gm-Gg: AZFdTZe+0xJhvh7GwXMiibrJV1O8er51HQsz58ZuLeYtktZuIkIBKh6xV4HtYFFV+t+
	FYQepZFEKT0p9lhk/MDIceDlWJaOV1fWCah+Rd5T/YtOKKiQnOMlm/9yCCLduPgWyRFNfoPi4OM
	Grbv/AsWgFKnj//9Tlj1yB8i1u0AN2iBYhDLwRMRfpYFRcPj69nPLoSmhXXPhV0ia4+5RoS1cT1
	YlhR9OqnTi+nXM7tZpCrHkHKGeZ57qnIv+aO2SRdug1n+u5z6npcBZbb7bGxPmhyVbUsIceszPS
	X1tae3XxHlUKQ8TupNTJfNwF5yEEIa0DK4Gzkmm2A8dNZYG6DIfYUIyJPjiNFywH/Cy5fpdJW7i
	dprMYfDAv4Kh8zYXs9sTN8A8JJJsVFihqLYRERcM9y4ZQBiVQjOgWQExdHNSSGifk25ggxBIHSF
	ZoRUJQfGZjw+72r5lFp3iyFVXZWdEUPglL1ProdVqLtMEEmd3hGxJ1rA4uw/cIhXm0Rr9WRCoAs
	RwYx0ChqIyL66Yju0lI7ReUgXccqjXYbv8+bC8Slb27Y98KAH5teMA3dnMR8a+pnRkLhphTY+N0
	qXVHzDwy4kCOs0t0n8mP0pp3G2/KsJlfZRvekRDZxou9rBhiYOc=
X-Received: by 2002:a05:7301:578e:b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38b278395a5mr40769566eec.28.1798745690016;
        Thu, 31 Dec 2026 11:34:50 -0800 (PST)
Received: from raiz ([45.251.35.93])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm67206521eec.26.2026.12.31.11.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:34:49 -0800 (PST)
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: herbert@gondor.apana.org.au
Cc: davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Subject: [PATCH 2/3] crypto: Account for netlink framing in dump size estimate
Date: Fri,  1 Jan 2027 01:04:23 +0530
Message-ID: <20261231193424.39466-3-raizudeen.kerneldev@gmail.com>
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

CRYPTO_MSG_GETALG dump allocates CRYPTO_REPORT_MAXSIZE per algorithm,
but that macro counts only the payload structs and omits the netlink
message header and attribute headers. The worst case record is really
380 bytes, not 352. So the batches fill up early and the dump needs more
recvmsg() round trips than necessary.

Add a helper that sizes the full record and use it for the dump
estimate.

Fixes: 5219a5342ab13 ("crypto: user - Fix size of netlink dump message")
Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
---
 crypto/crypto_user.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/crypto/crypto_user.c b/crypto/crypto_user.c
index cf7c5382d27c..da7db434eb67 100644
--- a/crypto/crypto_user.c
+++ b/crypto/crypto_user.c
@@ -406,6 +406,19 @@ static const struct crypto_link {
 	[CRYPTO_MSG_GETSTAT	- CRYPTO_MSG_BASE] = { .doit = crypto_reportstat},
 };
 
+/*
+ * Maximum size of one algorithm record in a dump. This includes the netlink
+ * message header with its crypto_user_alg payload, the priority attribute
+ * and largest report attribute. CRYPTO_REPORT_MAXSIZE counts the payload
+ * structs only and omits the netlink framing, so it cannot be used here.
+ */
+static unsigned long crypto_dump_recsize(void)
+{
+	return NLMSG_SPACE(sizeof(struct crypto_user_alg)) +
+		nla_total_size(sizeof(u32)) +
+		nla_total_size(sizeof(struct crypto_report_blkcipher));
+}
+
 static int crypto_user_rcv_msg(struct sk_buff *skb, struct nlmsghdr *nlh,
 			       struct netlink_ext_ack *extack)
 {
@@ -431,7 +444,7 @@ static int crypto_user_rcv_msg(struct sk_buff *skb, struct nlmsghdr *nlh,
 
 		down_read(&crypto_alg_sem);
 		list_for_each_entry(alg, &crypto_alg_list, cra_list)
-			dump_alloc += CRYPTO_REPORT_MAXSIZE;
+			dump_alloc += crypto_dump_recsize();
 		up_read(&crypto_alg_sem);
 
 		{
-- 
2.53.0

