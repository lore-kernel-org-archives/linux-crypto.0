Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798781777;
	b=eShACk+0EGLfZsKKdFX0eHkX6/p+tcTjqzNqpzSB3NytcmqAnsqItCJPu3kZPuynHQbh
	 ypVwHN24oy03HPiKD6tFJiQITzZt0c01u5Nr7FULmzQsPHt2Mh/0B4gIldgHTqg6SvHTW
	 ydRD7jbcjy/uFiXV72OcFc3hL4dezt+F3W0EohICNxjBkovhzsur6SfMfrQzWVwdIO2T/
	 m3EBrnWdNyZhU6sgB6hBGZN4mZhbaG8pUUq6L7OHL22d7kJrmBotS6YdGAUxUs4CCkd3T
	 cgd29giOo4EJWZpjnAofn3qMTCdYVoL8Oj6q0SMh53qvGH2S7Lq2a8BqsWUq42+7CJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798781777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dxZIzvXQAsPjrZpnL9oZ7doERJ3nsDykXI8nMnXiVtA=;
	b=C+iUGCIVXWcg/poCAsyEf8OpPnfTOsHuJcN27AmdapiNIIN2O/X06B5Agj7Y0od47u8C
	 BvJGHD63p+vbVIRNka36GXOn49TS5Ey2/qcD+s8nHK9gj7LiU2Ynnd8nJ+kZSgIANo6jt
	 zn1/7nd2kN6eFgG6dWWUqHzJ36iAts8TGuSefMQNXoKoz+AfsWDXhbuXNNSNoazSNeXY1
	 Ozl1HmahFH57eMR28B6cu/HDdrInEdtoMLKhwDkQHrw9cwTJ7OdbhFcqlMP1cPAO9jSg1
	 bXu9p+CxBq9+Zvec+Pf/8gBRXxnPTEPKoHrjRBHsV9kHmmCgMIe5nP4ifPGjgZLSeeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYriZK6k;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F879606A684
	for <linux-crypto@vger.kernel.org>; Fri,  1 Jan 2027 05:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F879606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYriZK6k
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so10141586eec.1
        for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 21:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798781776; x=1799386576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dxZIzvXQAsPjrZpnL9oZ7doERJ3nsDykXI8nMnXiVtA=;
        b=lYriZK6kSMjtAsAH9LcBSFExBshl/Gn/2JcFPH8RPWC4phA5CWGW4Yah+73NGqSpE5
         07y7UCxxHYsRuRzeO70ryyDe2+3QcEkNTSnqtrcyYg2YYape6jmYtszeXYAOa6Q/wp9P
         fiAJa/8+f+EWL9t/KqHE5TRtwq4HXbWQ1A5FJXL6wt0VrzkPXetFicg+8W5o0FpaEwnI
         eVNTgeqmNh70FCEN2bT8rID22ZPJE/S25kGvTR2/nTiGeiRsZiO06oyU7wYhU+k8sArJ
         4ffo8WlVJE3auWH8l0CNKo/XzuKwYfSGyKBRzcVQdjNz/ESspHPrMJUi73+3Mstz/vRb
         2EWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798781776; x=1799386576;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dxZIzvXQAsPjrZpnL9oZ7doERJ3nsDykXI8nMnXiVtA=;
        b=ZnbDjRXi4aMG245XeIOa6x+xq7GpcyBpYAIsr5nlTQ+178tTXWVi6PxeAmr3x3LkeL
         nkOWxf4NiBaSBWMYAHcAMdrqu5oSJRWrSgA5Y7vb7TXVdbrW+xuWfg7H8Y+KJPu4F+SB
         ggnOeXmBAvXigPu+aXHhMcRBOsvUUZvEZb2NjDWEctsI8gswyuorF6HD+tbq/GyQF56l
         73DQONYwL/LWqEWUQ4l8qcn+Fl8iYMjF4r1FJH1/GdTTrOF7RXwGtyTTdAyu2Mott+t2
         NiON0ENoMxepILGSk2C+7Wl1fofyzwAtqeY0JmHiGm8KUDMgFQFqZsoOd8sDPDPMvYQj
         HDlQ==
X-Gm-Message-State: AB4q+uGCHcnCYa76CAhKbk4yOXEJf5HHgRnW7GoDxvmFQjJ6+70cTz8T
	2znEKQy0XKY30AQUjL7CxcsRcmqLFa8yAWNzNbUsyf50Tx9ImaDLPlg6
X-Gm-Gg: AZFdTZcFa95lGDnwD4N2Hie2Y9x/22hA3IrRUEiXYqu1Q6OVE96wSPhYYsn4l+9ZQ/U
	/KYHOGLsz5uvfcy9i5khTtmGSENFaS9WnGknIpm12ojAs1vZwrTebZ0ZQTHs4CrIZ1ewVEvRgdT
	VVrbClZTnvwBz76Qb6D4HfO4WHmipClR/ij/rjf81PjsqW3ju8gnTozMze+Cu4u9QN7jBvLFBkJ
	+5Hm5IUr+6GOx5Am98ddA1vjaqPdxQc+54vqL9mpw/dEXHQVH+Vzk3B/2y0AnESCN4iBSlUN44k
	kXYBWtXAeDvggrNbTfrzV7dCyIxG0/qKgxOZ5vJFe5QJ67iu2G7eACbp7pYmHYhETjsQVqkeSts
	btNxXPYkcMtnDdhqFIfis24HzJ7q8Qf0PWKVlzG7+Lz1jll7+mI+h2WhZfRhoUFp9uyeivkZPQ8
	Je0U4J/hQ4EEFWCgHqyENi1UUqTecbAPBO4Lp1T5yrmU966/VdpSV85K9xIzMPN3O6c59/GWKcr
	qclRi+Ys+lxXHzt7puLI1OJfcWu4ARp4vuqVmePvMyp3GiSkhfIlwOb7weypbt2hnBMbyiV5kNY
	5cjQr7m9gIg1ov8HB/TnBrNUF700bWYufbtL10DXNQBNzHQ3gUrSTDSwmcD12DgF6jlvEo2o6Mq
	WqlrPEaiBJY6AegTTn3Lxr+A33vWYsgi6sCMmq5t8fAZWcrWf8JgKPs6qNnKMh7rEGktI/m9Wn2
	aIFU/bPSb6z62/V5XphYXAUU/1ehHQdFnnkxdBh43K24/b/Eg2Y2SuplrUdtSh
X-Received: by 2002:a05:7300:4349:b0:386:636f:c25e with SMTP id 5a478bee46e88-38b278ce674mr41795788eec.12.1798781776147;
        Thu, 31 Dec 2026 21:36:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm63859241eec.6.2026.12.31.21.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:36:15 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Steve Lin <steven.lin1@broadcom.com>,
	Rob Rice <rob.rice@broadcom.com>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: bcm - fix reading the status of CCM requests
Date: Thu, 31 Dec 2026 21:35:58 -0800
Message-ID: <20270101053558.1773628-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The response for CCM is padded before the ICV, so the status that
follows the ICV is aligned. However, handle_aead_req() provides a buffer
for the same padding again between them. A part of the status then ends
up in there, and spum_status_process() doesn't see its error bits. A
message with a wrong ICV is accepted.

Don't add the padding twice.

Found with the crypto self-tests on a Meraki MX65W (BCM58625).

Fixes: 9d12ba86f818 ("crypto: brcm - Add Broadcom SPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/bcm/cipher.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/bcm/cipher.c b/drivers/crypto/bcm/cipher.c
index ec9fe0607f7e..b4f4e5f8713d 100644
--- a/drivers/crypto/bcm/cipher.c
+++ b/drivers/crypto/bcm/cipher.c
@@ -1276,6 +1276,7 @@ static int handle_aead_req(struct iproc_reqctx_s *rctx)
 	u32 spu_hdr_len;
 	u32 db_size;
 	u32 stat_pad_len;
+	u32 rx_stat_pad_len;
 	u32 pad_len;
 	struct brcm_message *mssg;	/* mailbox message */
 	struct spu_request_opts req_opts;
@@ -1449,7 +1450,10 @@ static int handle_aead_req(struct iproc_reqctx_s *rctx)
 
 	stat_pad_len = spu->spu_wordalign_padlen(db_size);
 
-	if (stat_pad_len)
+	/* For CCM, the padding before the ICV already aligns the status */
+	rx_stat_pad_len = ctx->cipher.mode == CIPHER_MODE_CCM ? 0 :
+								stat_pad_len;
+	if (rx_stat_pad_len)
 		rx_frag_num++;
 	pad_len = aead_parms.data_pad_len + stat_pad_len;
 	if (pad_len) {
@@ -1505,7 +1509,7 @@ static int handle_aead_req(struct iproc_reqctx_s *rctx)
 	err = spu_aead_rx_sg_create(mssg, req, rctx, rx_frag_num,
 				    aead_parms.assoc_size,
 				    aead_parms.ret_iv_len, resp_len, digestsize,
-				    stat_pad_len);
+				    rx_stat_pad_len);
 	if (err)
 		return err;
 
-- 
2.98.0

