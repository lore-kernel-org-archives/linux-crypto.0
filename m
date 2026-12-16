Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797427406;
	b=J3BmMM3qD2tkAgaJdHrq7iy8R2EzSXA7lvrXLUrgMlfQiMOG6RlSqIKSee08f9wiJQBn
	 CKYBtg6hdOFGTbfmZxjAznsbtIRSA7PsoeGwzCyOMOMzQMfuOPQaOwZUrhufD2iNrpavc
	 z0UoMDcxLiCO8pFeG0FT8WttHUDq2+rS4RtJEqmQkDMZ7SthOoVNwV+YEL0k4FFDGZy4f
	 FpsFZRvVvTSyKW/S5LAc0Q6DRDgb3+VUNnswChJ5qmpqfgUCqKPK7Ed/OHlgCfH/uqMeO
	 vt0pnlu00K0OF25nbzkvJiI5LIbAYVvLRBmLlQ7Yh5Q8YTgdWJfxujOueRfzrj408gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427406;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=850j5pUJzMsDH4Wv41b6r7AQAPqMGPHs9rPBvlx3t3s=;
	b=xcjwMKC08lqpQWNYtgZ+Zg4XKy/ptS327LRRZNvkEarGoRnRK5Ot0+IIKT10PVoJeV74
	 orBE5+tTqkAUrwVc82zO4B7luawbGRXs/hlIio1ERyRDGJ5JE4V/TkkjCY1xKLNLh8Nvu
	 fxewUTVIDdswCQfhendiMm2uaYses7tw+9xpeVPn63ujiHJdME5fqEbICYFUV6LMuYrA/
	 XV1JVR75ZUxaHJm/kbQoHpzOQw+MJsEKsQVOey/WBE3Y6/Tz8UEbDKB6G/ZhEBO1W2/Bj
	 zKmhbS1EFQMoTpGJnAZDQgYQ3COGQoyhwOCdVeIFYEyHTKg76FSpGb/kPNV6bnTjZUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMECDhj6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE5F606A31D;
	Wed, 16 Dec 2026 13:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMECDhj6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797427405;
	b=bek1Rr1JhS8oEFM9QeqgNEjE0IAZPJVTSxCgUQ8yP8W8kYIXBgvaFsfYj2Jm1y6lK+Ev
	 kM8dMlXf8vl6Dsd2OtD/zgvssB9CimoCdeudjmVopt4HnXchJOlrYrgFDFdEqZ+PUi7MT
	 6JBMl6EXzbMd0xeU0PKG7PgI83vz4ywCS8g0nbp9lmTGFEDuls95HWe3uwaWX4m/LNSmv
	 4QBT4LU1bt9RDeFVKUk1vv0SjqEE7wAbbO/P8fAe9d+a6Co4ittxlVIiKZQaxQPfBc3VQ
	 R52ZCLZVEuxTR5w6l+bDAewueZ9X6vWq36Cl7n3ztZSJlH+z5o8OzDCCIQLRPj9PnwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427405;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=850j5pUJzMsDH4Wv41b6r7AQAPqMGPHs9rPBvlx3t3s=;
	b=i9XKmjdwfoeEYXIqt6f2ZeYrGXQwnrM7LRyCGS4sJ58Xm3PBcrN8bBqloe4uQenMIedI
	 Wsc7PY0UpvWwjPkaDq6np9Pa+7tiu2BywCOUwGNkR6UmtyhzYmJHwsHXDFV7DsI6ADP7P
	 fl0/wmxjJTC0P/xXBYjJNR27Ui9e4yq5G2Vr11C8LQd0wNhA+jm61ZWPTwOHhjUByIzAZ
	 DrxUT0v1uZQgfsXX9mj4nos7hy8dTp0r6kbH6QQzGuKrUsDxNUbCABd+uA/Bmr5cZ34d6
	 2yfmzM4n0ADgBlhIvo9umKPPJRZk4fKq8mQP+evvvwatnrGzvJtQHqypfwjzxVR449g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2D9F71F01562;
	Wed, 16 Dec 2026 13:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427405;
	bh=850j5pUJzMsDH4Wv41b6r7AQAPqMGPHs9rPBvlx3t3s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eMECDhj6gGneDbS3WfLHZTxGK3qpa7jw9/UNh9pPu5XfC2Qtlvc3gpzFsArf+Z9Ps
	 WS2fUzHHs2/dg1NXK1PSPRxWHcBTuWgttLJLk9kDUdl3xC0h7JF/SabNOhBzUIZ6UP
	 DNA5uf5jb/W5kJLksqpBUBw90BoNtsDDiBtS/FxCf+JwVD5el8LOm5EqQzwVMAnFjn
	 6gLwtTvAA8GcwfTF0SItgw7JpR5d/JZ6cB/xM55BVc63kknD8eWbBpoeFDs5nuQf/S
	 AA4wdSdWbrKdDlLq6R+ZmHrRQY62L+7DjkBjgZlaWMJ8CPTIQHuh0PnfIMHV4r1Vqc
	 oQjDOHHdE3fsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A99FB546EA;
	Wed, 16 Dec 2026 13:23:24 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 08:23:20 -0500
Subject: [PATCH RFC net-next v2 1/4] tls: move the key install out of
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
Message-Id: <20261216-keyupdate-handshake-rfc-v2-1-02e4ea588eca@gmail.com>
References: <20261216-keyupdate-handshake-rfc-v2-0-02e4ea588eca@gmail.com>
In-Reply-To: <20261216-keyupdate-handshake-rfc-v2-0-02e4ea588eca@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427403; l=5154;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=uauB25zkLqZLj3sBZkItxyAKn5SCgEBnI/zrSXi0qjw=;
 b=NGBwqIy8QHXr78SbF0tmjfNjqy5YybrDlEzwr/u69A92M9u9lIexUZzKPB3iRdQh9ti3DOHih
 V19NlHrka/FBRCaGzJdnuRilMN6BgGfvj8RpLuTaZQe5qNqBQ/pR1FX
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


