Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989146;
	b=UopkR6RHVdp01JDmag5T3pbAN4Uwn4vS6EIBH+nUOhv/4J0QQP4Nb5hjpx24Tze82hgE
	 JtVCHEDbwdfMIzZN/LqpfAC6TL7i82BpCeZX6IDqloAsXpPHXqYMOb92YUzzR51fIIVmt
	 axuxqUlbTxp/0Ygae+McBfv6W8q/DCKDfQ41XCn3NSbN7YCac21oENMknlXKzMJDHEcMe
	 23/U0tS/4a3aIFtb9d+ktCek9acGk8E0BgQFszFbDcW3GvEShIhjfobIfUl2H8x4oNStI
	 sKrWb80q9N6FhC9qU/mnh2603DaxsAT9e4WCyfviFPRp2jfGLh2ZACMtpZJAN/ORS3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989146;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=2yI0cWRKIo21sAt8/4pqYO1VteGaTO/jQ8kM8jWBiJo=;
	b=TlAcEk7nnnr+gbk76oUvTbBJixo8N8fdTZm4t2u2YjGe8nJ9kTkPbniq/ISKzLJWgYVl
	 sE2L33gmRLSp41nqebYymbvC0gTdOF7YHQ9UrUWK2yiQpGolf0S01/3VrWJNo4HZ4mosq
	 PUMB2hjr8eobe+ZWvwuCDUkEmzI0IT64tuWiAdXXbU2eWnNe2vnM37Oo7o507ERzknk+F
	 ezqk3Irpwp3KWrrjlMFzAdRfA4mLc3JgHa8dSNF8DLIykg0eAChEjiO+cJ2QcT3NV8G0z
	 SeJ74ercioLPDmUXpGgXvY9LY394ckZXrfuPmYujMvc1FKo4kjZnMYo6KjaX5byu2lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=EVr2L4ek;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=l5iqcODO;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=CygDIhC4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=K39dg8ga;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09771606A31D;
	Fri, 11 Dec 2026 11:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09771606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=EVr2L4ek;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=l5iqcODO;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=CygDIhC4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=K39dg8ga
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 142011F8BB;
	Fri, 11 Dec 2026 11:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796989144; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2yI0cWRKIo21sAt8/4pqYO1VteGaTO/jQ8kM8jWBiJo=;
	b=EVr2L4ekVb90hUvcaT/8RG3kBNxeX1DOVbIo5jWbMdzPpzquy8p/fnCL2BYyrxoRz81Mjs
	MLmEZUuYNTNLiHsaCPj6NgD1vZUNAsEieZzah/4ebMDmU8Mdl/s/NSxjHiWf+Cx/GnU/2G
	94j097eK96PfeQZk3vgKE/TNaCsdmVU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796989144;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2yI0cWRKIo21sAt8/4pqYO1VteGaTO/jQ8kM8jWBiJo=;
	b=l5iqcODOzCQTMsYtt6OX+hzZEKuGvtqxfbQ2lNDPeVf13QykXCdLv+XhCb1kuX5+kkuDGP
	Q6UcUKooLhCSjZBA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=CygDIhC4;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=K39dg8ga
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796989143; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2yI0cWRKIo21sAt8/4pqYO1VteGaTO/jQ8kM8jWBiJo=;
	b=CygDIhC4jacuivn0pHDkBCYBhwI4hMAfuzH+8VkZ1WfP62ks3YQgcx9Ei9CTG/QPA4o6QM
	8bOl6e1Jorkwn9CMAQ8ux4U5Y3aP1MksIuedGFm9A8W46nJ4TFUrNFKGnlkDLBRi2osAgd
	P2u6nyHZEU3O8IsFR9ZVKDotlnCn+oc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796989143;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2yI0cWRKIo21sAt8/4pqYO1VteGaTO/jQ8kM8jWBiJo=;
	b=K39dg8gaaQlcUKfGGETYChphuJRJii4m8vwFoHyj8ywKvVr3q9UBuYvt66OUCZr+0ceWXy
	ZNg1ud6MUjfYwyCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A402C1344D;
	Fri, 11 Dec 2026 11:39:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Bk5WH9bgG2tiTgAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 11 Dec 2026 11:39:02 +0000
Message-ID: <3b5f0d99-a4f9-4e1d-9ee9-a63ba7f19b66@suse.de>
Date: Fri, 11 Dec 2026 12:39:02 +0100
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next 4/4] handshake: perform TLS 1.3 KeyUpdate
To: martin.nvme.dev@gmail.com, Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Hannes Reinecke <hare@kernel.org>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
 Alistair Francis <alistair.francis@wdc.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-4-42c927f5b26c@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261210-keyupdate-handshake-rfc-v1-4-42c927f5b26c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[26];
	FREEMAIL_TO(0.00)[gmail.com,queasysnail.net,kernel.org,davemloft.net,redhat.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[google.com,gmail.com,fiberby.net,kernel.org,linbit.com,zx2c4.com,gondor.apana.org.au,wdc.com,vger.kernel.org,lists.linux.dev,lists.infradead.org,lists.linbit.com,dell.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.00
X-Spam-Level: 
X-Rspamd-Queue-Id: 142011F8BB
X-Spam-Flag: NO

On 12/10/26 8:11 PM, Martin Belanger via B4 Relay wrote:
> From: Martin Belanger <martin.belanger@dell.com>
> 
> When the agent passed the traffic secrets, attach a tls_handshake_ops
> handler to the socket. It sends a KeyUpdate when the TX key reaches
> keyupdate_records records (default 2^24, RFC 9846 section 5.5), answers
> a KeyUpdate with update_requested, ends the connection if the peer sends
> more than 8 KeyUpdates per second, and derives the next keys with
> HKDF-Expand-Label.
> 
> keyupdate_request is for tests only: it sets update_requested in each
> KeyUpdate sent.
> 
> Signed-off-by: Martin Belanger <martin.belanger@dell.com>
> ---
>   net/Kconfig               |   2 +
>   net/handshake/Makefile    |   2 +-
>   net/handshake/handshake.h |   2 +
>   net/handshake/keyupdate.c | 263 ++++++++++++++++++++++++++++++++++++++++++++++
>   net/handshake/tlshd.c     |  29 ++++-
>   5 files changed, 296 insertions(+), 2 deletions(-)
> 
> diff --git a/net/Kconfig b/net/Kconfig
> index 102c7daeb9fc..a38ea8891020 100644
> --- a/net/Kconfig
> +++ b/net/Kconfig
> @@ -93,6 +93,8 @@ source "net/xdp/Kconfig"
>   config NET_HANDSHAKE
>   	bool
>   	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP
> +	select CRYPTO_LIB_SHA256
> +	select CRYPTO_LIB_SHA512
>   	default y
>   
>   config NET_HANDSHAKE_KUNIT_TEST
> diff --git a/net/handshake/Makefile b/net/handshake/Makefile
> index ef4d9a2112bd..4ca4d843b329 100644
> --- a/net/handshake/Makefile
> +++ b/net/handshake/Makefile
> @@ -8,6 +8,6 @@
>   #
>   
>   obj-y += handshake.o
> -handshake-y := alert.o genl.o netlink.o request.o tlshd.o trace.o
> +handshake-y := alert.o genl.o keyupdate.o netlink.o request.o tlshd.o trace.o
>   
>   obj-$(CONFIG_NET_HANDSHAKE_KUNIT_TEST) += handshake-test.o
> diff --git a/net/handshake/handshake.h b/net/handshake/handshake.h
> index da61cadd1ad3..cbf24e89c70c 100644
> --- a/net/handshake/handshake.h
> +++ b/net/handshake/handshake.h
> @@ -82,6 +82,8 @@ struct handshake_net *handshake_pernet(struct net *net);
>   struct handshake_req *handshake_req_alloc(const struct handshake_proto *proto,
>   					  gfp_t flags);
>   int handshake_req_hash_init(void);
> +int handshake_keyupdate_attach(struct sock *sk, const u8 *tx, const u8 *rx,
> +			       unsigned int len);
>   void handshake_req_hash_destroy(void);
>   void *handshake_req_private(struct handshake_req *req);
>   struct handshake_req *handshake_req_hash_lookup(struct sock *sk);
> diff --git a/net/handshake/keyupdate.c b/net/handshake/keyupdate.c
> new file mode 100644
> index 000000000000..6d6b3850f8b9
> --- /dev/null
> +++ b/net/handshake/keyupdate.c
> @@ -0,0 +1,263 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* Copyright (c) 2026 Dell Technologies Inc. or its subsidiaries.
> + *
> + * TLS 1.3 KeyUpdate for kTLS sockets whose handshake ran through
> + * net/handshake, RFC 9846 sections 4.7.3, 5.5 and 7.
> + *
> + * The handshake agent passes the application traffic secrets in the
> + * DONE command. This file keeps them and handles KeyUpdate: it parses a
> + * received KeyUpdate, builds the KeyUpdate to send, and derives the
> + * next keys. kTLS decides where in the record stream each step runs.
> + */
> +
> +#include <crypto/sha2.h>
> +#include <linux/jiffies.h>
> +#include <linux/moduleparam.h>
> +#include <linux/slab.h>
> +#include <linux/string.h>
> +#include <linux/unaligned.h>
> +#include <net/sock.h>
> +#include <net/tls.h>
> +
> +#include "handshake.h"
> +
> +/* KeyUpdate: msg_type, 24-bit length, request_update */
> +#define HS_KU_MSG_SIZE		5
> +#define HS_KU_NOT_REQUESTED	0
> +#define HS_KU_REQUESTED		1
> +
> +#define HS_KU_MAX_SECRET	SHA384_DIGEST_SIZE
> +
> +/* A peer that sends more KeyUpdates than this in one second ends the
> + * connection.
> + */
> +#define HS_KU_RX_MAX_PER_SEC	8
> +
> +/* Section 4.7.3: the epoch must not exceed 2^48-1. The application
> + * traffic secrets start at epoch 3.
> + */
> +#define HS_KU_MAX_UPDATES	(BIT_ULL(48) - 4)
> +
> +/* Section 5.5 allows 2^24.5 full-size records per AES-GCM key */
> +static unsigned long long keyupdate_records = BIT_ULL(24);
> +module_param(keyupdate_records, ullong, 0644);
> +MODULE_PARM_DESC(keyupdate_records,
> +		 "Records per TX key before a KeyUpdate (default 2^24)");
> +
> +static bool keyupdate_request;
> +module_param(keyupdate_request, bool, 0644);
> +MODULE_PARM_DESC(keyupdate_request,
> +		 "Test only: ask the peer to update in each KeyUpdate sent");
> +
> +struct hs_keyupdate {
> +	u8 tx[HS_KU_MAX_SECRET];
> +	u8 rx[HS_KU_MAX_SECRET];
> +	unsigned int len;
> +	u64 tx_updates;
> +	bool reply;		/* peer set update_requested */
> +	bool asked;		/* we set it, no answer yet */
> +	u8 rx_count;
> +	unsigned long rx_window;
> +};
> +
> +#define HS_HKDF_LABEL_PREFIX		"tls13 "
> +#define HS_HKDF_LABEL_PREFIX_LEN	(sizeof(HS_HKDF_LABEL_PREFIX) - 1)
> +#define HS_HKDF_LABEL_MAX		32
> +
> +/* HKDF-Expand-Label with an empty context, section 7.1. The secret is a
> + * traffic secret of the hash length, and no output is longer than the
> + * hash, so HKDF-Expand is a single HMAC.
> + */
> +static int hs_hkdf_expand_label(const u8 *secret, size_t secret_len,
> +				const char *label, u8 *out, size_t out_len)
> +{
> +	u8 info[2 + 1 + HS_HKDF_LABEL_PREFIX_LEN + HS_HKDF_LABEL_MAX + 1 + 1];
> +	size_t label_len = strlen(label);
> +	u8 tmp[SHA384_DIGEST_SIZE];
> +	size_t pos = 0;
> +
> +	if (secret_len != SHA256_DIGEST_SIZE &&
> +	    secret_len != SHA384_DIGEST_SIZE)
> +		return -EINVAL;
> +	if (!out_len || out_len > secret_len || label_len > HS_HKDF_LABEL_MAX)
> +		return -EINVAL;
> +
> +	put_unaligned_be16(out_len, info);
> +	pos += 2;
> +	info[pos++] = HS_HKDF_LABEL_PREFIX_LEN + label_len;
> +	memcpy(info + pos, HS_HKDF_LABEL_PREFIX, HS_HKDF_LABEL_PREFIX_LEN);
> +	pos += HS_HKDF_LABEL_PREFIX_LEN;
> +	memcpy(info + pos, label, label_len);
> +	pos += label_len;
> +	info[pos++] = 0;	/* empty context */
> +	info[pos++] = 1;	/* HKDF-Expand counter */
> +
> +	if (secret_len == SHA256_DIGEST_SIZE)
> +		hmac_sha256_usingrawkey(secret, secret_len, info, pos, tmp);
> +	else
> +		hmac_sha384_usingrawkey(secret, secret_len, info, pos, tmp);
> +
> +	memcpy(out, tmp, out_len);
> +	memzero_explicit(tmp, sizeof(tmp));
> +
> +	return 0;
> +}
> +
> +static int hs_ku_rx_record(void *priv, const u8 *data, unsigned int len,
> +			   unsigned int full_len)
> +{
> +	struct hs_keyupdate *ku = priv;
> +	int flags;
> +
> +	if (!len || data[0] != TLS_HANDSHAKE_KEYUPDATE)
> +		return 0;
> +
> +	/* A KeyUpdate must end its record (section 5.1) */
> +	if (full_len != HS_KU_MSG_SIZE || len != HS_KU_MSG_SIZE)
> +		return -EBADMSG;
> +	if (data[1] || data[2] || data[3] != 1)
> +		return -EBADMSG;
> +	if (data[4] != HS_KU_NOT_REQUESTED && data[4] != HS_KU_REQUESTED)
> +		return -EBADMSG;
> +
> +	if (!ku->rx_count || time_after(jiffies, ku->rx_window + HZ)) {
> +		ku->rx_window = jiffies;
> +		ku->rx_count = 0;
> +	}
> +	if (++ku->rx_count > HS_KU_RX_MAX_PER_SEC) {
> +		net_warn_ratelimited("handshake: peer sent more than %d KeyUpdates in one second\n",
> +				     HS_KU_RX_MAX_PER_SEC);
> +		return -EBADMSG;
> +	}
> +
> +	/* Any KeyUpdate from the peer answers our update_requested */
> +	ku->asked = false;
> +
> +	flags = TLS_HS_CONSUMED | TLS_HS_RX_REKEY;
> +	if (data[4] == HS_KU_REQUESTED) {
> +		ku->reply = true;
> +		flags |= TLS_HS_TX_PENDING;
> +	}
> +	pr_debug("handshake: KeyUpdate received, update_requested=%u\n",
> +		 data[4]);
> +
> +	return flags;
> +}
> +
> +static int hs_ku_tx_record(void *priv, u8 *buf, unsigned int size,
> +			   bool limit)
> +{
> +	struct hs_keyupdate *ku = priv;
> +	u8 request = HS_KU_NOT_REQUESTED;
> +
> +	if (ku->tx_updates >= HS_KU_MAX_UPDATES) {
> +		/* Ignore update_requested. At the limit the connection
> +		 * must end.
> +		 */
> +		ku->reply = false;
> +		return limit ? -EKEYEXPIRED : 0;
> +	}
> +	if (size < HS_KU_MSG_SIZE)
> +		return -EINVAL;
> +
> +	/* A reply must carry update_not_requested */
> +	if (!ku->reply && READ_ONCE(keyupdate_request) && !ku->asked) {
> +		request = HS_KU_REQUESTED;
> +		ku->asked = true;
> +	}
> +
> +	buf[0] = TLS_HANDSHAKE_KEYUPDATE;
> +	buf[1] = 0;
> +	buf[2] = 0;
> +	buf[3] = 1;
> +	buf[4] = request;

memzero()?

> +	pr_debug("handshake: KeyUpdate sent, update_requested=%u reply=%d limit=%d\n",
> +		 request, ku->reply, limit);
> +
> +	return HS_KU_MSG_SIZE;
> +}
> +
> +static int hs_ku_next_key(void *priv, bool tx, u8 *key, unsigned int key_len,
> +			  u8 *iv, unsigned int iv_len)
> +{
> +	struct hs_keyupdate *ku = priv;
> +	u8 *secret = tx ? ku->tx : ku->rx;
> +	u8 next[HS_KU_MAX_SECRET];
> +	int rc;
> +

memzero(next) before use?

> +	rc = hs_hkdf_expand_label(secret, ku->len, "traffic upd", next,
> +				  ku->len);
> +	if (!rc)
> +		rc = hs_hkdf_expand_label(next, ku->len, "key", key, key_len);
> +	if (!rc)
> +		rc = hs_hkdf_expand_label(next, ku->len, "iv", iv, iv_len);
> +	if (!rc) {
> +		memcpy(secret, next, ku->len);
> +		if (tx) {
> +			ku->tx_updates++;
> +			ku->reply = false;
> +		}
> +	}
> +
> +	memzero_explicit(next, sizeof(next));
> +
> +	return rc;
> +}
> +
> +static void hs_ku_release(void *priv)
> +{
> +	kfree_sensitive(priv);
> +}
> +
> +static const struct tls_handshake_ops hs_ku_ops = {
> +	.rx_record	= hs_ku_rx_record,
> +	.tx_record	= hs_ku_tx_record,
> +	.next_key	= hs_ku_next_key,
> +	.release	= hs_ku_release,
> +};
> +
> +/**
> + * handshake_keyupdate_attach - handle KeyUpdate on a kTLS socket
> + * @sk: socket with both kTLS keys installed
> + * @tx: TX application traffic secret
> + * @rx: RX application traffic secret
> + * @len: length of each secret: 32 (SHA-256) or 48 (SHA-384)
> + *
> + * Return: 0 on success, or a negative errno. On error the socket works
> + * as before, without KeyUpdate.
> + */
> +int handshake_keyupdate_attach(struct sock *sk, const u8 *tx, const u8 *rx,
> +			       unsigned int len)
> +{
> +	struct tls_context *ctx;
> +	struct hs_keyupdate *ku;
> +	u64 limit;
> +	int rc;
> +
> +	if (len != SHA256_DIGEST_SIZE && len != SHA384_DIGEST_SIZE)
> +		return -EINVAL;
> +
> +	ku = kzalloc_obj(*ku);
> +	if (!ku)
> +		return -ENOMEM;
> +	memcpy(ku->tx, tx, len);
> +	memcpy(ku->rx, rx, len);
> +	ku->len = len;
> +
> +	lock_sock(sk);
> +	ctx = tls_sw_ctx_tls13(sk);
> +	if (!ctx) {
> +		rc = -EOPNOTSUPP;
> +		goto out;
> +	}
> +	/* ChaCha20-Poly1305 has no record limit */
> +	limit = ctx->prot_info.cipher_type == TLS_CIPHER_CHACHA20_POLY1305 ?
> +		0 : READ_ONCE(keyupdate_records);
> +	rc = tls_set_handshake_ops(sk, &hs_ku_ops, ku, limit);
> +out:
> +	release_sock(sk);
> +	if (rc)
> +		kfree_sensitive(ku);
> +
> +	return rc;
> +}
> diff --git a/net/handshake/tlshd.c b/net/handshake/tlshd.c
> index 7567150c2a4f..dcc45731b708 100644
> --- a/net/handshake/tlshd.c
> +++ b/net/handshake/tlshd.c
> @@ -85,6 +85,30 @@ static void tls_handshake_remote_peerids(struct tls_handshake_req *treq,
>   	}
>   }
>   
> +/* The handshake agent passed the TLS 1.3 traffic secrets: let
> + * net/handshake perform KeyUpdate. Without them, or on error, the
> + * session works as before.
> + */
> +static void tls_handshake_keyupdate(struct sock *sk, struct genl_info *info)
> +{
> +	struct nlattr *tx = info->attrs[HANDSHAKE_A_DONE_TX_SECRET];
> +	struct nlattr *rx = info->attrs[HANDSHAKE_A_DONE_RX_SECRET];
> +	int rc;
> +
> +	if (!tx || !rx)
> +		return;
> +	if (nla_len(tx) != nla_len(rx)) {
> +		pr_warn_ratelimited("handshake: TX and RX secret lengths differ\n");
> +		return;
> +	}
> +
> +	rc = handshake_keyupdate_attach(sk, nla_data(tx), nla_data(rx),
> +					nla_len(tx));
> +	if (rc)
> +		pr_warn_ratelimited("handshake: KeyUpdate not available (%d)\n",
> +				    rc);
> +}
> +
>   /**
>    * tls_handshake_done - callback to handle a CMD_DONE request
>    * @req: socket on which the handshake was performed
> @@ -101,8 +125,11 @@ static void tls_handshake_done(struct handshake_req *req,
>   	if (info)
>   		tls_handshake_remote_peerids(treq, info);
>   
> -	if (!status)
> +	if (!status) {
>   		set_bit(HANDSHAKE_F_REQ_SESSION, &req->hr_flags);
> +		if (info)
> +			tls_handshake_keyupdate(req->hr_sk, info);
> +	}
>   
>   	treq->th_consumer_done(treq->th_consumer_data, status,
>   			       treq->th_peerid[0]);
> 

The rest looks okay.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
