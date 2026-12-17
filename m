Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514136;
	b=GCb/x7wO2ix9xbqcqXtEHogxHceatgvBAFeEe4X1g1nQOhLzDizV++OgrIG5mNGA3RpN
	 +p3yhcTogFQAvQWy/gq/7qSBCjPBEuas7+MqDisQY3HAuRVvSQsHCCf4P04H7sso3mNzx
	 DyqcaPowC3dRgGGHZR6eXOo+mEr1xl9TrmMZ7K3fKkP2Mk330cQ2bOjJK9NqIeOmby0iT
	 ZzVYod9SUf/u2Mg6StqgMikkJHTgoNO4+1pwW8e/Tays0KsOvlyI5mXEzi+zxiavMrchd
	 w+3FYrFdk7pXJsC/kRcwpAKlEu9MIPfM1Im7R2/UE+FwjtGhp5Adl9SWbzXLPPTAN9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514136;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=hopHB2wDqN5tZ5dahTCGPykJqYvqS7EJUWxHSK8HAdY=;
	b=j2yn1lQakUt9qo835X/1kiyRf3EE/kkj6TScz4qGDkLjC573uJ4+oUEpdXObglL2xpwn
	 rlKSlRWJAmj9k5P+vwwg8FIjiI4gmOQLQmaWhooCcF9PAPwnTrBvubGwjYUhcO3/sX+EX
	 QNP/eUJsMTe3xf0wSGETf2BX0nKDIUHBZfYytOId7UzmAMyENIqsHdwL/uVY1DncUQpmY
	 LllaxCn7iQrT85YNNe1I00R8c+MFkB3h7Qsr69+rOcTaUFW0KPgruN5VcdlribA7Aw6p7
	 w+krK0dEmgqnqZDV2y3CUnIWsSj5Rn6fkel+Wws0p6B8FJwBCFUdia46LuBTkPEGWXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5HPEN0Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A22606A684;
	Thu, 17 Dec 2026 13:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5HPEN0Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514135;
	b=pMiCBisfa2aaG6iVLeYEAlHM9AUvYk9884FbByHYguZIaP2W5cePByaxG9dgFRu+zh1h
	 eLkq5uh8ZjoLPwDBxkJeJtr8lZgNVgzEut63z0dXNY83X+omIgy8PtsaaUDQ+9bkCOQvE
	 +Q9x3JtKdvzHJlsjB0L8xGt9ORIQ815lJttGKlYhcfeIRg+6qebAnvKAYXqE4LeAm4cZU
	 8wBYbKjrP9xS1XMPJmpj4nu4SEsbY3B8yyDOxxWZcZzh0qF4iQRJKzJjPDQuyhq1u1Be+
	 XcCs5c+5weLzRItlCfLpdtaq6TRKEvvQkH7MSuB8JmdtEsyFYaH1P1dTUgpB1Ifw4IA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514135;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hopHB2wDqN5tZ5dahTCGPykJqYvqS7EJUWxHSK8HAdY=;
	b=EIAePXE1bBNzk0bIdMCcKdcDPIQDW3F9Xf8uz445AOXR4o3vb9W7eFu/CWhsfzFAYakn
	 BslWTuaYGLrv3zZrPIun8gqt2jES9oQBd/KzftLitAp4WVklMXQjmEi62H9etU0l2JVOR
	 6vDR7d+ntT91rMbSvEpg8AQmLxjjaO3t0biR/pIBN8bm+LRP3gidPojtBfD9eXBxAJwas
	 YbnTJmQR0IIVomLEdRAAOWusG3OJyDn7xe4CLSmM9y/k7KxpFZi6UnD+BNjIt6BrfnyU7
	 4sQ827bJFzRCwwsTdpZYXfsTxnmgA8P8imLan8bXkTumWsT/gcC1KPqKMoGxC8HO3SA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D17901F01567;
	Thu, 17 Dec 2026 13:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514135;
	bh=hopHB2wDqN5tZ5dahTCGPykJqYvqS7EJUWxHSK8HAdY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f5HPEN0Q3/+21l4oglMiVZqSrkP3yWjWzML5FnG33kzgRKL+g6UQGBQavEKtLbwsp
	 Z/7d0q9DsIWFCNxomkNOrZAPKJYbHGZJ6bKeBO9/IYtw7lU+1i+gAoKn0Ul93NTeVb
	 yNmndogAip8sLlKGx1Anv//1MvT3WqadawBVy95XQzNas0fLpRXcDNSTpQFclq4hVF
	 D3E//GNSuvxqvjfHY3xFsfMKI4LAmFAxDcAwuxobt6qFk1hLjGBoo75zaM6XEYX1xu
	 Th5tBGwo96Tzjl7lxuHIL/tkJpDWNtFdgJHWCwbyvnEQzZrC+Z1utdDT5BWCcd7rB6
	 lQVurdfrKDrQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5DF9954CAF;
	Thu, 17 Dec 2026 13:28:54 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 08:28:27 -0500
Subject: [PATCH RFC net-next v3 3/4] handshake: pass the traffic secrets in
 the DONE command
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
Message-Id: <20261217-keyupdate-handshake-rfc-v3-3-e45efc101fde@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514132; l=5115;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=1fsMTf4rGVVNT8VWQ86XaqjJ/5f03uYOxXCSZW/dIT8=;
 b=0nn+YqIWlm1E217c0xc69utVg02c0dGmEN0huI2vZ+OXsPJWupsStXx+E9OFt23qNaoPEuWqa
 h4my0/547YxDkA/FTdVCzE3VBh3A8bUPiaDwa+PzqBVWTNRQ5jSXc0U
X-Developer-Key: i=martin.nvme.dev@gmail.com; a=ed25519;
 pk=4K+XXetGK35w2LzRRddd/bbHawZU222BN+YZRuSpN+k=
X-Endpoint-Received: by B4 Relay for martin.nvme.dev@gmail.com/20261014
 with auth_id=1176
X-Original-From: Martin Belanger <martin.nvme.dev@gmail.com>
Reply-To: martin.nvme.dev@gmail.com

From: Martin Belanger <martin.belanger@dell.com>

Add the tx-secret and rx-secret attributes, so that the handshake agent
can pass the TLS 1.3 application traffic secrets to the kernel. An agent
that does not send them gets the current behavior. An agent detects
support from the policy of the DONE command.

Clear both attributes in the netlink message before the DONE command
returns.

The new attributes start at 5. Attribute 4 is reserved for the session
tag of the "TLS session tags" series.

Link: https://lore.kernel.org/r/20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
---
 Documentation/netlink/specs/handshake.yaml | 13 +++++++++++++
 include/uapi/linux/handshake.h             |  2 ++
 net/handshake/genl.c                       |  6 ++++--
 net/handshake/netlink.c                    | 25 +++++++++++++++++++------
 4 files changed, 38 insertions(+), 8 deletions(-)

diff --git a/Documentation/netlink/specs/handshake.yaml b/Documentation/netlink/specs/handshake.yaml
index 0498ada2dd97..35953d0af7c7 100644
--- a/Documentation/netlink/specs/handshake.yaml
+++ b/Documentation/netlink/specs/handshake.yaml
@@ -96,6 +96,17 @@ attribute-sets:
         name: remote-auth
         type: s32
         multi-attr: true
+      -
+        name: tx-secret
+        type: binary
+        value: 5
+        checks:
+          max-len: 48
+      -
+        name: rx-secret
+        type: binary
+        checks:
+          max-len: 48
 
 operations:
   list:
@@ -133,6 +144,8 @@ operations:
             - status
             - sockfd
             - remote-auth
+            - tx-secret
+            - rx-secret
 
 mcast-groups:
   list:
diff --git a/include/uapi/linux/handshake.h b/include/uapi/linux/handshake.h
index f907aa082520..896a5c92ce89 100644
--- a/include/uapi/linux/handshake.h
+++ b/include/uapi/linux/handshake.h
@@ -59,6 +59,8 @@ enum {
 	HANDSHAKE_A_DONE_STATUS = 1,
 	HANDSHAKE_A_DONE_SOCKFD,
 	HANDSHAKE_A_DONE_REMOTE_AUTH,
+	HANDSHAKE_A_DONE_TX_SECRET = 5,
+	HANDSHAKE_A_DONE_RX_SECRET,
 
 	__HANDSHAKE_A_DONE_MAX,
 	HANDSHAKE_A_DONE_MAX = (__HANDSHAKE_A_DONE_MAX - 1)
diff --git a/net/handshake/genl.c b/net/handshake/genl.c
index 26e3efec64ca..245cf0875de8 100644
--- a/net/handshake/genl.c
+++ b/net/handshake/genl.c
@@ -18,10 +18,12 @@ static const struct nla_policy handshake_accept_nl_policy[HANDSHAKE_A_ACCEPT_HAN
 };
 
 /* HANDSHAKE_CMD_DONE - do */
-static const struct nla_policy handshake_done_nl_policy[HANDSHAKE_A_DONE_REMOTE_AUTH + 1] = {
+static const struct nla_policy handshake_done_nl_policy[HANDSHAKE_A_DONE_RX_SECRET + 1] = {
 	[HANDSHAKE_A_DONE_STATUS] = NLA_POLICY_MAX(NLA_U32, MAX_ERRNO),
 	[HANDSHAKE_A_DONE_SOCKFD] = { .type = NLA_S32, },
 	[HANDSHAKE_A_DONE_REMOTE_AUTH] = { .type = NLA_S32, },
+	[HANDSHAKE_A_DONE_TX_SECRET] = NLA_POLICY_MAX_LEN(48),
+	[HANDSHAKE_A_DONE_RX_SECRET] = NLA_POLICY_MAX_LEN(48),
 };
 
 /* Ops table for handshake */
@@ -37,7 +39,7 @@ static const struct genl_split_ops handshake_nl_ops[] = {
 		.cmd		= HANDSHAKE_CMD_DONE,
 		.doit		= handshake_nl_done_doit,
 		.policy		= handshake_done_nl_policy,
-		.maxattr	= HANDSHAKE_A_DONE_REMOTE_AUTH,
+		.maxattr	= HANDSHAKE_A_DONE_RX_SECRET,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
 };
diff --git a/net/handshake/netlink.c b/net/handshake/netlink.c
index 73b8314d9010..fc4ce822cbf7 100644
--- a/net/handshake/netlink.c
+++ b/net/handshake/netlink.c
@@ -130,6 +130,12 @@ int handshake_nl_accept_doit(struct sk_buff *skb, struct genl_info *info)
 	return err;
 }
 
+static void handshake_wipe_attr(struct nlattr *attr)
+{
+	if (attr)
+		memzero_explicit(nla_data(attr), nla_len(attr));
+}
+
 int handshake_nl_done_doit(struct sk_buff *skb, struct genl_info *info)
 {
 	struct net *net = sock_net(skb->sk);
@@ -137,20 +143,21 @@ int handshake_nl_done_doit(struct sk_buff *skb, struct genl_info *info)
 	struct socket *sock;
 	int fd, status, err;
 
-	if (GENL_REQ_ATTR_CHECK(info, HANDSHAKE_A_DONE_SOCKFD))
-		return -EINVAL;
+	if (GENL_REQ_ATTR_CHECK(info, HANDSHAKE_A_DONE_SOCKFD)) {
+		err = -EINVAL;
+		goto out;
+	}
 	fd = nla_get_s32(info->attrs[HANDSHAKE_A_DONE_SOCKFD]);
 
 	sock = sockfd_lookup(fd, &err);
 	if (!sock)
-		return err;
+		goto out;
 
 	req = handshake_req_hash_lookup(sock->sk);
 	if (!req) {
 		err = -EBUSY;
 		trace_handshake_cmd_done_err(net, req, sock->sk, err);
-		sockfd_put(sock);
-		return err;
+		goto out_put;
 	}
 
 	trace_handshake_cmd_done(net, req, sock->sk, fd);
@@ -160,8 +167,14 @@ int handshake_nl_done_doit(struct sk_buff *skb, struct genl_info *info)
 		status = -(int)nla_get_u32(info->attrs[HANDSHAKE_A_DONE_STATUS]);
 
 	handshake_complete(req, status, info);
+	err = 0;
+
+out_put:
 	sockfd_put(sock);
-	return 0;
+out:
+	handshake_wipe_attr(info->attrs[HANDSHAKE_A_DONE_TX_SECRET]);
+	handshake_wipe_attr(info->attrs[HANDSHAKE_A_DONE_RX_SECRET]);
+	return err;
 }
 
 static unsigned int handshake_net_id;

-- 
2.55.0


