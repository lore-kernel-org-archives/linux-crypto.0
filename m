Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514135;
	b=WhOSt5Nyo0UQ9Q78dzOUe3oWzstMQbLu8Y1drTXdWcZqTTvRiUanEvvEt4rZBHDaThWw
	 wev3HwyRGSIhBLqeItNtxGEwGy3GKHd3e/Tj6AvP8mOdtse+O+jT4apu45oz6gkVZD+Z3
	 IpKcvJnMA3qVP0k4aDjxJnT7OBtcKwgnD0AaAybfo2tqAyhCy9yJG3yvVrOj7n61T8l0C
	 fMfxf8q7itj86rxgttwwl7YrTECvZ/tkb3epNfLg3VWw4FcXtKKn5bBIMt0S48WQ8eIKP
	 /9RWPJ+VVElURrl9VSgCx1zTewWPFud0HHsHeZWUIwN6OsxNEPG0Cyiat5T5gR3N9rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514135;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=850j5pUJzMsDH4Wv41b6r7AQAPqMGPHs9rPBvlx3t3s=;
	b=PGGQoaNPb2V+paQdlBP/mzqEf3Yv9D+hzVGgjNWXWcHUMddtbtJ9kMHPRsowgbifk4mj
	 5vIf7WcM8nQ8YZtjU+hv0wd/d8F6hI/27LzztSmEpa8qR0p/YVQZOtnWSd8fGsurGHZ1S
	 xCrNv/w6EeAkA985SaWZoYxAqtlqEJ20xvhz+HOL+uCChnnFQRVwyBqPr/R7qDTcJzlj1
	 zWF1teVHBp2aRerJb96OeW5ALXyobUOrjHveXLsfV1GPO/nEAajISsM7bQblyokfErAtz
	 EZLtVazYebKe4l6oR/WYrTCvEoPryhnOJ6L0mR4ftwtMjErD2n2jDoM2Qy65OKU1dFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IE3U5MQf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7134E606A331;
	Thu, 17 Dec 2026 13:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IE3U5MQf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514135;
	b=lQYXkti1VAkYuEZsIvGCd31WF99zt9SSbxhQ13Y2TALj71u8yONmwntRqqOe3kVEyRYf
	 any+pUjYVEZXWMb/B1h+yqz8xeMwQ7D8AuDeeAydUN/LP38AyQr4H8xlVAk+/BHLPTyOk
	 eUd6vBLp9tKOkyOO4yCkF9o0AnvNU5GbMFCJIcZYHqp5tf9QF8cXC9b1RiNzbTXZjksYB
	 Qw6IacPyOZJ/m+il6EJV/jwy10vScEdE9ZZatcMC0YcmNnLW9WVpQ709/Fvz6Qso2+PCG
	 rma0eIhIU8bcF6mSCK6xPTXa0ibc1naAHlzL9z1pPgpOBDo2yO/H6MXGUcIALyEfN9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514135;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=850j5pUJzMsDH4Wv41b6r7AQAPqMGPHs9rPBvlx3t3s=;
	b=z9xAeFQtg/JNbgBEdagso94fR80diBxUJ/zfLtSu5SPEYUN/O+rKQOZQFzY9liIqJdaP
	 AgDXKX2FmfNfNdVp12u8DWucO29BLsZfOL2Z7hZ7P79G0jrFaVL9B+dxkgw9b67rhxkpg
	 4hOlr4IMy6D9cZsPsGItEf/xMafPq+Iqhjx3EaSi4R5vvyNNM3cxuNTrd1AQz/UwEWrma
	 h9F9PKHZm+YhetSFbXGq1d+9zm8ZR42bcTYF3FtMFLDniejtOYVLEQRUvxVUOuh5s0rV1
	 EByQw2+5/T9GUzKqGKxocDEMoZEPC7DY39pgHUu02MAuYroIuQ97ZHd6JVDdAELpJHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6FE531F01568;
	Thu, 17 Dec 2026 13:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514135;
	bh=850j5pUJzMsDH4Wv41b6r7AQAPqMGPHs9rPBvlx3t3s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IE3U5MQfGk/Oi/z0AR/eRpBJkZmhajqMmsm3yQLFF57+5pt+WHvGqdF1gRPhjttyq
	 NN6XFh564SDj939NQ9LqrbC0Y0WHRkDhBwg1GcS7BF1AOcWZcU/KCVV9TFrD1roXqH
	 VUSyraeLorRTCTSyxnvBjACIzhQF6Mo16Oa17xuBZhVRpvtP2w6xM8HX+7RTLjlgF2
	 vwrrl6RoymJXHJ0UK4rE9FOFS3gvJYXZYsqQ37VwXCpTMLsIK3hARIMQxQjuf8OXOQ
	 F6LhsV4IxK0m1YT+qcvF1oVGYXZD09zPMPEhRPzC0v6KcrmfJNi1ApORyFIFpGUk2l
	 0tlfVq6VFs7xg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EFED554CA0;
	Thu, 17 Dec 2026 13:28:53 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 08:28:25 -0500
Subject: [PATCH RFC net-next v3 1/4] tls: move the key install out of
 do_tls_setsockopt_conf()
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-keyupdate-handshake-rfc-v3-1-e45efc101fde@gmail.com>
References: <20261217-keyupdate-handshake-rfc-v3-0-e45efc101fde@gmail.com>
In-Reply-To: <20261217-keyupdate-handshake-rfc-v3-0-e45efc101fde@gmail.com>
To: Sabrina Dubroca <sd@queasysnail.net>, 
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>, 
 Donald Hunter <donald.hunter@gmail.com>, 
 =?utf-8?q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>, 
 Hannes Reinecke <hare@kernel.org>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, 
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 David Laight <david.laight.linux@gmail.com>, 
 Martin Belanger <martin.nvme.dev@gmail.com>, netdev@vger.kernel.org, 
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org, 
 linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Belanger <martin.belanger@dell.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514132; l=5154;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=uauB25zkLqZLj3sBZkItxyAKn5SCgEBnI/zrSXi0qjw=;
 b=uPO8mI3QT4buz2gsZOqpXi7LHFqU+ti8EUK3/KCtIYqUw/DNN7LsmJtD9d0xnMPoAI64hxbyI
 DaTU/8/wW/yDSeDlFDrTsxxbMd2vGHZpYBLUFn++5oRk84drPnzs6MG
X-Developer-Key: i=martin.nvme.dev@gmail.com; a=ed25519;
 pk=4K+XXetGK35w2LzRRddd/bbHawZU222BN+YZRuSpN+k=
X-Endpoint-Received: by B4 Relay for martin.nvme.dev@gmail.com/20261014
 with auth_id=1176
X-Original-From: Martin Belanger <martin.nvme.dev@gmail.com>
Reply-To: martin.nvme.dev@gmail.com

From: Martin Belanger <martin.belanger@dell.com>

The next patch lets the kernel install TLS 1.3 keys for KeyUpdate.
Use one function for both, so that such a key takes the same path as
a key set with the TLS_TX or TLS_RX socket option, including device
offload.

No functional change.

Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
---
 net/tls/tls.h      |   2 +
 net/tls/tls_main.c | 112 +++++++++++++++++++++++++++++------------------------
 2 files changed, 64 insertions(+), 50 deletions(-)

diff --git a/net/tls/tls.h b/net/tls/tls.h
index 60a37bdaaa25..52de61fd1312 100644
--- a/net/tls/tls.h
+++ b/net/tls/tls.h
@@ -147,6 +147,8 @@ void tls_strp_abort_strp(struct tls_strparser *strp, int err);
 int init_prot_info(struct tls_prot_info *prot,
 		   const struct tls_crypto_info *crypto_info,
 		   const struct tls_cipher_desc *cipher_desc);
+int tls_install_crypto_info(struct sock *sk, int tx,
+			    struct tls_crypto_info *new_crypto_info);
 int tls_set_sw_offload(struct sock *sk, int tx,
 		       struct tls_crypto_info *new_crypto_info);
 void tls_update_rx_zc_capable(struct tls_context *tls_ctx);
diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
index d24e86e7f42d..7b117caf7602 100644
--- a/net/tls/tls_main.c
+++ b/net/tls/tls_main.c
@@ -618,6 +618,65 @@ static int validate_crypto_info(const struct tls_crypto_info *crypto_info,
 	return 0;
 }
 
+/* Install a key for one direction: offload it to the device if possible,
+ * in software otherwise. @new_crypto_info replaces the current TLS 1.3
+ * key. NULL installs the first key, from ctx->crypto_send or
+ * ctx->crypto_recv. Called with the socket locked.
+ */
+int tls_install_crypto_info(struct sock *sk, int tx,
+			    struct tls_crypto_info *new_crypto_info)
+{
+	struct tls_context *ctx = tls_get_ctx(sk);
+	int conf, rc;
+
+	if (tx) {
+		rc = tls_set_device_offload(sk);
+		conf = TLS_HW;
+		if (!rc) {
+			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXDEVICE);
+			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXDEVICE);
+		} else {
+			rc = tls_set_sw_offload(sk, 1, new_crypto_info);
+			if (rc)
+				return rc;
+
+			if (new_crypto_info) {
+				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXREKEYOK);
+			} else {
+				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXSW);
+				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
+			}
+			conf = TLS_SW;
+		}
+		ctx->tx_conf = conf;
+	} else {
+		rc = tls_set_device_offload_rx(sk, ctx);
+		conf = TLS_HW;
+		if (!rc) {
+			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXDEVICE);
+			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
+		} else {
+			rc = tls_set_sw_offload(sk, 0, new_crypto_info);
+			if (rc)
+				return rc;
+
+			if (new_crypto_info) {
+				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYOK);
+			} else {
+				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
+				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
+			}
+			conf = TLS_SW;
+		}
+		if (!new_crypto_info)
+			tls_sw_strparser_arm(sk, ctx);
+		ctx->rx_conf = conf;
+	}
+	update_sk_prot(sk, ctx);
+
+	return 0;
+}
+
 static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 				  unsigned int optlen, int tx)
 {
@@ -629,7 +688,6 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 	union tls_crypto_context tmp = {};
 	bool update = false;
 	int rc = 0;
-	int conf;
 
 	/* TLS and sockmap are mutually exclusive. A socket already in a
 	 * sockmap (i.e. with a psock attached) cannot be upgraded to TLS.
@@ -707,55 +765,9 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 		goto err_crypto_info;
 	}
 
-	if (tx) {
-		rc = tls_set_device_offload(sk);
-		conf = TLS_HW;
-		if (!rc) {
-			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXDEVICE);
-			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXDEVICE);
-		} else {
-			rc = tls_set_sw_offload(sk, 1,
-						update ? crypto_info : NULL);
-			if (rc)
-				goto err_crypto_info;
-
-			if (update) {
-				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXREKEYOK);
-			} else {
-				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXSW);
-				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
-			}
-			conf = TLS_SW;
-		}
-	} else {
-		rc = tls_set_device_offload_rx(sk, ctx);
-		conf = TLS_HW;
-		if (!rc) {
-			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXDEVICE);
-			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
-		} else {
-			rc = tls_set_sw_offload(sk, 0,
-						update ? crypto_info : NULL);
-			if (rc)
-				goto err_crypto_info;
-
-			if (update) {
-				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYOK);
-			} else {
-				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
-				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
-			}
-			conf = TLS_SW;
-		}
-		if (!update)
-			tls_sw_strparser_arm(sk, ctx);
-	}
-
-	if (tx)
-		ctx->tx_conf = conf;
-	else
-		ctx->rx_conf = conf;
-	update_sk_prot(sk, ctx);
+	rc = tls_install_crypto_info(sk, tx, update ? crypto_info : NULL);
+	if (rc)
+		goto err_crypto_info;
 
 	if (update)
 		return 0;

-- 
2.55.0


