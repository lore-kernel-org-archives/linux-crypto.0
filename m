Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796929893;
	b=Hw5vlXdcYIAsJs5WKleIJtQOEzsPOvwBUBg693AvR8vGG4cEN+XtgKTkBlcb6x8lqZ7Q
	 FXJoPWMHdzuq7FRqP126BSCuyxPQT9pwITtPfh2Gf93kwoXXWaSWQ7Bf6xUxZSeOlQgu6
	 VhwZHmirEgVkS0f7HUqn73c4TWF+XjKJuahgDd2v5kxs6vyZstonITJ6OfUSHV1gqHbum
	 1XVVXVyRZqF4L12zKQ/aokkOQXiwXnnVwvvTeN7Egsxgmu8yg+pil5mUCMck0Bibdpq/Q
	 Qlwb/IUrQb3Z6eUW0gN71yOtjzeTPNaZpcGjwOHK7UGp9/d+4su7hoTCvzfy+cd1OuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929893;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=hDFIMX7GhmrpOYELU6e6fhE8u2tYQRq+R/clB54/Smo=;
	b=RK7qtzE5eNKUGJIvwAXdTrZsvnBFnA2XnpGRzfhKvhSf8i/JF29E/RgBu+qQp9kft1vK
	 rRObMhDTS4tL+DCBm+l45iGfgxj/JYJKxReSGQwimCDPckcvcGio/LWiI5oHe26w/Qsnm
	 MzjTy/gvrl/cwAHm4ZFawfATNcxqm0+pWx0OBXNILmiMYduS2oZk3yBwtBjdTgMPN9JMm
	 Q+yKPKCEUexBzdLZNuKBTxVjA/mFojZkuHdQwNIeBNaabqFUfRjfghd/SrFJ3soIoY95e
	 +FKuKh8GBBp7ySw/B3ik3b6NFB4oy9pgbeH5bO/4MY7Yd2sYOxeGdimeupP1pbhl7NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqnFirtF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC91606A680;
	Thu, 10 Dec 2026 19:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqnFirtF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796929893;
	b=GdSo3JtT/c6eQai8j+P910cdt80QFyOeIKEZcyqdsdz2Q11Jw94mZP6zo2YK8bxug5t2
	 gAiw7dKqLSEeK3GAWuPT5N8wbRaroNNsPtD1VmCN98qRBFqZ5MULeAe/DWg6vYBHy6++V
	 fI8aTOZeG0NqlFpcHAFjU+Ls8+XR8afPebLEVqNmZbkCxZM1ANXYwBpVn1KSacJ/O1jgu
	 8CKgulWgzRs0rfrackDk4x2+1A3AL8w2Y9jKyXG7P1IusVDIol0TswNjs/CQPiy8BNuq8
	 6f6J4TijANhf1PRyxn9IkWtZl7vSXfkzMtDZm11H9a4fYoLFKz+vfwaPtIIzco7OO6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796929893;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hDFIMX7GhmrpOYELU6e6fhE8u2tYQRq+R/clB54/Smo=;
	b=VZzb2npcMAwJ4LJjZF0SPhvUuMUXIT7zJQtcR6J3XnsT3OGW8hTcjALD+og7rWkqB5U5
	 I7X5pVpMfl2XYvQTxY5r5mlQMib7lnk5M8bKjYcbPiL6fZDn07ZIXUQ9VX44+PpXEeoTf
	 di7LCu0sGWqU+7TQTi+tRsNoFxTvF8VKVq3TjU323rYNktmgek2PaQd9K7nT/YoY9sD88
	 BtJePMXqcRkqQXLYMXTsoLs3rsxQNfHg/uHHd5kNjg+mBI4fkBMzilxbtk3skFgHhGhUf
	 vpWVuck1U14zVIL0/5glaquVP9Inr+4PRmZtjhf98CTOGvWNv9B7ryoEW5ThtnCM8TQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 913221F00A10;
	Thu, 10 Dec 2026 19:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929893;
	bh=hDFIMX7GhmrpOYELU6e6fhE8u2tYQRq+R/clB54/Smo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MqnFirtFrvewujYY9B1hTNK5bqo6EflkGzntBJs+hDl/YixmAzHgKRub0LURfoZGF
	 thmleQG5O9p+dNwlTchQjvppNQ8uOINpyLZb0WtD8hPVl2cE7C6yBdbor+sNB+NFvT
	 MEjxNxC8C/PaY2vfbejay7YEdyn1AakFUrW63ighRJaBWJzMn0Cjne9oZWKxMoqmVv
	 +HWZnF16ZvjuF4BpQIQfG4T8EV5iZvzoxDSF0WtX+5TABXsfjiAoaNB/7FCImGlC+D
	 qyanviBIY1KJZw+F1XjNTcfiO80FM92sWAjg7aY/o8Q4HDH+9PIcdF204y2d4pLbnD
	 14+wqr0CRfXGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2112C5228C;
	Thu, 10 Dec 2026 19:11:31 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 14:11:31 -0500
Subject: [PATCH RFC net-next 4/4] handshake: perform TLS 1.3 KeyUpdate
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
Message-Id: <20261210-keyupdate-handshake-rfc-v1-4-42c927f5b26c@gmail.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
In-Reply-To: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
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
 Martin Belanger <martin.nvme.dev@gmail.com>, netdev@vger.kernel.org, 
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org, 
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796929889; l=11660;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=fMPWkoUVnI+7DnMZqsYGxto1TVvzQ5G0QAsFLSss5Ho=;
 b=47fscTEvKqCEMPRaTfqk4o0wecm7i4NQ7vAJW2lYaVqxw/5EJiosmBW0YfM4nf58Um7/hwXcM
 7mXA0LT5vb1CouEVnkuLhBiIUoSqfWYp8cRH5jVvn/ni7ES5+z1c6K/
X-Developer-Key: i=martin.nvme.dev@gmail.com; a=ed25519;
 pk=4K+XXetGK35w2LzRRddd/bbHawZU222BN+YZRuSpN+k=
X-Endpoint-Received: by B4 Relay for martin.nvme.dev@gmail.com/20261014
 with auth_id=1176
X-Original-From: Martin Belanger <martin.nvme.dev@gmail.com>
Reply-To: martin.nvme.dev@gmail.com

From: Martin Belanger <martin.belanger@dell.com>

When the agent passed the traffic secrets, attach a tls_handshake_ops
handler to the socket. It sends a KeyUpdate when the TX key reaches
keyupdate_records records (default 2^24, RFC 9846 section 5.5), answers
a KeyUpdate with update_requested, ends the connection if the peer sends
more than 8 KeyUpdates per second, and derives the next keys with
HKDF-Expand-Label.

keyupdate_request is for tests only: it sets update_requested in each
KeyUpdate sent.

Signed-off-by: Martin Belanger <martin.belanger@dell.com>
---
 net/Kconfig               |   2 +
 net/handshake/Makefile    |   2 +-
 net/handshake/handshake.h |   2 +
 net/handshake/keyupdate.c | 263 ++++++++++++++++++++++++++++++++++++++++++++++
 net/handshake/tlshd.c     |  29 ++++-
 5 files changed, 296 insertions(+), 2 deletions(-)

diff --git a/net/Kconfig b/net/Kconfig
index 102c7daeb9fc..a38ea8891020 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -93,6 +93,8 @@ source "net/xdp/Kconfig"
 config NET_HANDSHAKE
 	bool
 	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP
+	select CRYPTO_LIB_SHA256
+	select CRYPTO_LIB_SHA512
 	default y
 
 config NET_HANDSHAKE_KUNIT_TEST
diff --git a/net/handshake/Makefile b/net/handshake/Makefile
index ef4d9a2112bd..4ca4d843b329 100644
--- a/net/handshake/Makefile
+++ b/net/handshake/Makefile
@@ -8,6 +8,6 @@
 #
 
 obj-y += handshake.o
-handshake-y := alert.o genl.o netlink.o request.o tlshd.o trace.o
+handshake-y := alert.o genl.o keyupdate.o netlink.o request.o tlshd.o trace.o
 
 obj-$(CONFIG_NET_HANDSHAKE_KUNIT_TEST) += handshake-test.o
diff --git a/net/handshake/handshake.h b/net/handshake/handshake.h
index da61cadd1ad3..cbf24e89c70c 100644
--- a/net/handshake/handshake.h
+++ b/net/handshake/handshake.h
@@ -82,6 +82,8 @@ struct handshake_net *handshake_pernet(struct net *net);
 struct handshake_req *handshake_req_alloc(const struct handshake_proto *proto,
 					  gfp_t flags);
 int handshake_req_hash_init(void);
+int handshake_keyupdate_attach(struct sock *sk, const u8 *tx, const u8 *rx,
+			       unsigned int len);
 void handshake_req_hash_destroy(void);
 void *handshake_req_private(struct handshake_req *req);
 struct handshake_req *handshake_req_hash_lookup(struct sock *sk);
diff --git a/net/handshake/keyupdate.c b/net/handshake/keyupdate.c
new file mode 100644
index 000000000000..6d6b3850f8b9
--- /dev/null
+++ b/net/handshake/keyupdate.c
@@ -0,0 +1,263 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Dell Technologies Inc. or its subsidiaries.
+ *
+ * TLS 1.3 KeyUpdate for kTLS sockets whose handshake ran through
+ * net/handshake, RFC 9846 sections 4.7.3, 5.5 and 7.
+ *
+ * The handshake agent passes the application traffic secrets in the
+ * DONE command. This file keeps them and handles KeyUpdate: it parses a
+ * received KeyUpdate, builds the KeyUpdate to send, and derives the
+ * next keys. kTLS decides where in the record stream each step runs.
+ */
+
+#include <crypto/sha2.h>
+#include <linux/jiffies.h>
+#include <linux/moduleparam.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/unaligned.h>
+#include <net/sock.h>
+#include <net/tls.h>
+
+#include "handshake.h"
+
+/* KeyUpdate: msg_type, 24-bit length, request_update */
+#define HS_KU_MSG_SIZE		5
+#define HS_KU_NOT_REQUESTED	0
+#define HS_KU_REQUESTED		1
+
+#define HS_KU_MAX_SECRET	SHA384_DIGEST_SIZE
+
+/* A peer that sends more KeyUpdates than this in one second ends the
+ * connection.
+ */
+#define HS_KU_RX_MAX_PER_SEC	8
+
+/* Section 4.7.3: the epoch must not exceed 2^48-1. The application
+ * traffic secrets start at epoch 3.
+ */
+#define HS_KU_MAX_UPDATES	(BIT_ULL(48) - 4)
+
+/* Section 5.5 allows 2^24.5 full-size records per AES-GCM key */
+static unsigned long long keyupdate_records = BIT_ULL(24);
+module_param(keyupdate_records, ullong, 0644);
+MODULE_PARM_DESC(keyupdate_records,
+		 "Records per TX key before a KeyUpdate (default 2^24)");
+
+static bool keyupdate_request;
+module_param(keyupdate_request, bool, 0644);
+MODULE_PARM_DESC(keyupdate_request,
+		 "Test only: ask the peer to update in each KeyUpdate sent");
+
+struct hs_keyupdate {
+	u8 tx[HS_KU_MAX_SECRET];
+	u8 rx[HS_KU_MAX_SECRET];
+	unsigned int len;
+	u64 tx_updates;
+	bool reply;		/* peer set update_requested */
+	bool asked;		/* we set it, no answer yet */
+	u8 rx_count;
+	unsigned long rx_window;
+};
+
+#define HS_HKDF_LABEL_PREFIX		"tls13 "
+#define HS_HKDF_LABEL_PREFIX_LEN	(sizeof(HS_HKDF_LABEL_PREFIX) - 1)
+#define HS_HKDF_LABEL_MAX		32
+
+/* HKDF-Expand-Label with an empty context, section 7.1. The secret is a
+ * traffic secret of the hash length, and no output is longer than the
+ * hash, so HKDF-Expand is a single HMAC.
+ */
+static int hs_hkdf_expand_label(const u8 *secret, size_t secret_len,
+				const char *label, u8 *out, size_t out_len)
+{
+	u8 info[2 + 1 + HS_HKDF_LABEL_PREFIX_LEN + HS_HKDF_LABEL_MAX + 1 + 1];
+	size_t label_len = strlen(label);
+	u8 tmp[SHA384_DIGEST_SIZE];
+	size_t pos = 0;
+
+	if (secret_len != SHA256_DIGEST_SIZE &&
+	    secret_len != SHA384_DIGEST_SIZE)
+		return -EINVAL;
+	if (!out_len || out_len > secret_len || label_len > HS_HKDF_LABEL_MAX)
+		return -EINVAL;
+
+	put_unaligned_be16(out_len, info);
+	pos += 2;
+	info[pos++] = HS_HKDF_LABEL_PREFIX_LEN + label_len;
+	memcpy(info + pos, HS_HKDF_LABEL_PREFIX, HS_HKDF_LABEL_PREFIX_LEN);
+	pos += HS_HKDF_LABEL_PREFIX_LEN;
+	memcpy(info + pos, label, label_len);
+	pos += label_len;
+	info[pos++] = 0;	/* empty context */
+	info[pos++] = 1;	/* HKDF-Expand counter */
+
+	if (secret_len == SHA256_DIGEST_SIZE)
+		hmac_sha256_usingrawkey(secret, secret_len, info, pos, tmp);
+	else
+		hmac_sha384_usingrawkey(secret, secret_len, info, pos, tmp);
+
+	memcpy(out, tmp, out_len);
+	memzero_explicit(tmp, sizeof(tmp));
+
+	return 0;
+}
+
+static int hs_ku_rx_record(void *priv, const u8 *data, unsigned int len,
+			   unsigned int full_len)
+{
+	struct hs_keyupdate *ku = priv;
+	int flags;
+
+	if (!len || data[0] != TLS_HANDSHAKE_KEYUPDATE)
+		return 0;
+
+	/* A KeyUpdate must end its record (section 5.1) */
+	if (full_len != HS_KU_MSG_SIZE || len != HS_KU_MSG_SIZE)
+		return -EBADMSG;
+	if (data[1] || data[2] || data[3] != 1)
+		return -EBADMSG;
+	if (data[4] != HS_KU_NOT_REQUESTED && data[4] != HS_KU_REQUESTED)
+		return -EBADMSG;
+
+	if (!ku->rx_count || time_after(jiffies, ku->rx_window + HZ)) {
+		ku->rx_window = jiffies;
+		ku->rx_count = 0;
+	}
+	if (++ku->rx_count > HS_KU_RX_MAX_PER_SEC) {
+		net_warn_ratelimited("handshake: peer sent more than %d KeyUpdates in one second\n",
+				     HS_KU_RX_MAX_PER_SEC);
+		return -EBADMSG;
+	}
+
+	/* Any KeyUpdate from the peer answers our update_requested */
+	ku->asked = false;
+
+	flags = TLS_HS_CONSUMED | TLS_HS_RX_REKEY;
+	if (data[4] == HS_KU_REQUESTED) {
+		ku->reply = true;
+		flags |= TLS_HS_TX_PENDING;
+	}
+	pr_debug("handshake: KeyUpdate received, update_requested=%u\n",
+		 data[4]);
+
+	return flags;
+}
+
+static int hs_ku_tx_record(void *priv, u8 *buf, unsigned int size,
+			   bool limit)
+{
+	struct hs_keyupdate *ku = priv;
+	u8 request = HS_KU_NOT_REQUESTED;
+
+	if (ku->tx_updates >= HS_KU_MAX_UPDATES) {
+		/* Ignore update_requested. At the limit the connection
+		 * must end.
+		 */
+		ku->reply = false;
+		return limit ? -EKEYEXPIRED : 0;
+	}
+	if (size < HS_KU_MSG_SIZE)
+		return -EINVAL;
+
+	/* A reply must carry update_not_requested */
+	if (!ku->reply && READ_ONCE(keyupdate_request) && !ku->asked) {
+		request = HS_KU_REQUESTED;
+		ku->asked = true;
+	}
+
+	buf[0] = TLS_HANDSHAKE_KEYUPDATE;
+	buf[1] = 0;
+	buf[2] = 0;
+	buf[3] = 1;
+	buf[4] = request;
+	pr_debug("handshake: KeyUpdate sent, update_requested=%u reply=%d limit=%d\n",
+		 request, ku->reply, limit);
+
+	return HS_KU_MSG_SIZE;
+}
+
+static int hs_ku_next_key(void *priv, bool tx, u8 *key, unsigned int key_len,
+			  u8 *iv, unsigned int iv_len)
+{
+	struct hs_keyupdate *ku = priv;
+	u8 *secret = tx ? ku->tx : ku->rx;
+	u8 next[HS_KU_MAX_SECRET];
+	int rc;
+
+	rc = hs_hkdf_expand_label(secret, ku->len, "traffic upd", next,
+				  ku->len);
+	if (!rc)
+		rc = hs_hkdf_expand_label(next, ku->len, "key", key, key_len);
+	if (!rc)
+		rc = hs_hkdf_expand_label(next, ku->len, "iv", iv, iv_len);
+	if (!rc) {
+		memcpy(secret, next, ku->len);
+		if (tx) {
+			ku->tx_updates++;
+			ku->reply = false;
+		}
+	}
+
+	memzero_explicit(next, sizeof(next));
+
+	return rc;
+}
+
+static void hs_ku_release(void *priv)
+{
+	kfree_sensitive(priv);
+}
+
+static const struct tls_handshake_ops hs_ku_ops = {
+	.rx_record	= hs_ku_rx_record,
+	.tx_record	= hs_ku_tx_record,
+	.next_key	= hs_ku_next_key,
+	.release	= hs_ku_release,
+};
+
+/**
+ * handshake_keyupdate_attach - handle KeyUpdate on a kTLS socket
+ * @sk: socket with both kTLS keys installed
+ * @tx: TX application traffic secret
+ * @rx: RX application traffic secret
+ * @len: length of each secret: 32 (SHA-256) or 48 (SHA-384)
+ *
+ * Return: 0 on success, or a negative errno. On error the socket works
+ * as before, without KeyUpdate.
+ */
+int handshake_keyupdate_attach(struct sock *sk, const u8 *tx, const u8 *rx,
+			       unsigned int len)
+{
+	struct tls_context *ctx;
+	struct hs_keyupdate *ku;
+	u64 limit;
+	int rc;
+
+	if (len != SHA256_DIGEST_SIZE && len != SHA384_DIGEST_SIZE)
+		return -EINVAL;
+
+	ku = kzalloc_obj(*ku);
+	if (!ku)
+		return -ENOMEM;
+	memcpy(ku->tx, tx, len);
+	memcpy(ku->rx, rx, len);
+	ku->len = len;
+
+	lock_sock(sk);
+	ctx = tls_sw_ctx_tls13(sk);
+	if (!ctx) {
+		rc = -EOPNOTSUPP;
+		goto out;
+	}
+	/* ChaCha20-Poly1305 has no record limit */
+	limit = ctx->prot_info.cipher_type == TLS_CIPHER_CHACHA20_POLY1305 ?
+		0 : READ_ONCE(keyupdate_records);
+	rc = tls_set_handshake_ops(sk, &hs_ku_ops, ku, limit);
+out:
+	release_sock(sk);
+	if (rc)
+		kfree_sensitive(ku);
+
+	return rc;
+}
diff --git a/net/handshake/tlshd.c b/net/handshake/tlshd.c
index 7567150c2a4f..dcc45731b708 100644
--- a/net/handshake/tlshd.c
+++ b/net/handshake/tlshd.c
@@ -85,6 +85,30 @@ static void tls_handshake_remote_peerids(struct tls_handshake_req *treq,
 	}
 }
 
+/* The handshake agent passed the TLS 1.3 traffic secrets: let
+ * net/handshake perform KeyUpdate. Without them, or on error, the
+ * session works as before.
+ */
+static void tls_handshake_keyupdate(struct sock *sk, struct genl_info *info)
+{
+	struct nlattr *tx = info->attrs[HANDSHAKE_A_DONE_TX_SECRET];
+	struct nlattr *rx = info->attrs[HANDSHAKE_A_DONE_RX_SECRET];
+	int rc;
+
+	if (!tx || !rx)
+		return;
+	if (nla_len(tx) != nla_len(rx)) {
+		pr_warn_ratelimited("handshake: TX and RX secret lengths differ\n");
+		return;
+	}
+
+	rc = handshake_keyupdate_attach(sk, nla_data(tx), nla_data(rx),
+					nla_len(tx));
+	if (rc)
+		pr_warn_ratelimited("handshake: KeyUpdate not available (%d)\n",
+				    rc);
+}
+
 /**
  * tls_handshake_done - callback to handle a CMD_DONE request
  * @req: socket on which the handshake was performed
@@ -101,8 +125,11 @@ static void tls_handshake_done(struct handshake_req *req,
 	if (info)
 		tls_handshake_remote_peerids(treq, info);
 
-	if (!status)
+	if (!status) {
 		set_bit(HANDSHAKE_F_REQ_SESSION, &req->hr_flags);
+		if (info)
+			tls_handshake_keyupdate(req->hr_sk, info);
+	}
 
 	treq->th_consumer_done(treq->th_consumer_data, status,
 			       treq->th_peerid[0]);

-- 
2.55.0


