Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440473;
	b=rBCfaoxtTXKeHOzvEfzyZyS8cyOELXmrPub2met7UC9l7++5xgR4ZOQ5JbZLp2yTWEsT
	 LHQKXC9C0W82zkiTdQjxtZr55OZUGnk4MS3+/GvNsyRb6YB1g6TWhUKKCWcLTIhlkjT8q
	 w+iOyhmx0Qq47/ELhQITsMU7G81+Fkib8KN95HYHwKjw1Rc2MZg2yqAsv9JpAVDARvbA0
	 Lmja+Hn7FuazPmRSv95THqVgN5rczDmjRBdze7a9J5nkMGxIvAisIWkxW77JgxTeSVAM3
	 uUC5mSdlb3UUXB/j23yCL15869t++BYCruwJMPdMdHATJ/VDytWDYfftnB3vSQhJdUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440473;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=LQdfaGG+Kh4QeBSh4NjZDuY14/DkPee79GH7DFUUfsc=;
	b=fFjncFOWOo8kL5aevJcmbjzzCzrYtu3tCaADaOCRCBqKuw3yC7UiR1YCKBoPxfvkJBYD
	 G3GpUrpyrvsNGpvJzy4qsFeu/qsjAyPwEYJSVhzK/9z9CBzUmsooOVrHjCfU93UtmqSlf
	 v8jEGgt8+s0/JTCe+i6xw+WDN4qKBGzDZbxN7LBPdR/0jliGXs0G1gxbXV7htR8/BQ+/4
	 vY8GccHuSHRlP2Ho2wMSgYELxg92DJHU1KzRIyaHVCwIhe5wEoHKch+uV0C2KJ1WDEqd4
	 0iwOjrGdpLeokCNoxwd0nuBe04RsxSLjwJ6GCeKXPdOCOdIk3bNT6bpeNFHh0gAVyTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uFkHpTGa;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xIW91Fv1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=q5DrvUv4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=z8f6uXlO;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBEB606A31D;
	Wed, 16 Dec 2026 17:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uFkHpTGa;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xIW91Fv1;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=q5DrvUv4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=z8f6uXlO
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 361D51FB50;
	Wed, 16 Dec 2026 17:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797440471; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LQdfaGG+Kh4QeBSh4NjZDuY14/DkPee79GH7DFUUfsc=;
	b=uFkHpTGajp0S1L005Pg4AczRQQT5CJSM3FQ1OLgBJG69pbcbAkL5kWYvh3O/C0nkP/5ylV
	SQZufIZzeiz7WopAHQZgJI/ZBAU7CsHF3Li0mZz0t+W3BIhcp1TCQ3tkCfaTyzpYrMx0cK
	KyGrqs3llwam92dmpV/1TlO+uSsGuog=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797440471;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LQdfaGG+Kh4QeBSh4NjZDuY14/DkPee79GH7DFUUfsc=;
	b=xIW91Fv1qrzwfLgeeqfLQu+7hpFE9JKLhtE5G7SofkHgOlfRG8AXEOSxzEW7N7ZLMQFH8I
	m+gpya7lesC/ufDA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797440470; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LQdfaGG+Kh4QeBSh4NjZDuY14/DkPee79GH7DFUUfsc=;
	b=q5DrvUv4nG8688IorHDUTXKtQY4KD2HQPptEMB7moFVUvquBnG/xKDqe8KlTQGbAG3HrPG
	Lgnbq+BT/QcJEM+F3ndQWvkudRB0QVuYyVwaQI3lMUszpDL0alqecVE+X8yNhNJnw9yTaE
	dlhI/3j4utSKN42Ab0XHRZKbeXEsDCc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797440470;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LQdfaGG+Kh4QeBSh4NjZDuY14/DkPee79GH7DFUUfsc=;
	b=z8f6uXlOwpGSdZBsrJY81/UYhHvdfFM9EQETEIk8RdxGzpfhyoa+3tNZeYwRjsVQryemXE
	Ag1qy3mjAk4H+yAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7CD9413505;
	Wed, 16 Dec 2026 17:01:09 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id gvGLGtXDImvfQQAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 17:01:09 +0000
Message-ID: <a7b866c0-9b8d-4174-b8b4-0465d7b62986@suse.de>
Date: Wed, 16 Dec 2026 18:01:04 +0100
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
Subject: Re: [PATCH RFC net-next v2 4/4] handshake: perform TLS 1.3 KeyUpdate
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
 Alistair Francis <alistair.francis@wdc.com>,
 David Laight <david.laight.linux@gmail.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
 Martin Belanger <martin.belanger@dell.com>
References: <20261216-keyupdate-handshake-rfc-v2-0-02e4ea588eca@gmail.com>
 <20261216-keyupdate-handshake-rfc-v2-4-02e4ea588eca@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261216-keyupdate-handshake-rfc-v2-4-02e4ea588eca@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -11.79
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[26];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[gmail.com,queasysnail.net,kernel.org,davemloft.net,redhat.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[google.com,gmail.com,fiberby.net,kernel.org,linbit.com,zx2c4.com,gondor.apana.org.au,wdc.com,vger.kernel.org,lists.linux.dev,lists.infradead.org,dell.com];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On 12/16/26 2:23 PM, Martin Belanger via B4 Relay wrote:
> From: Martin Belanger <martin.belanger@dell.com>
> 
> When the agent passed the traffic secrets, attach a tls_handshake_ops
> handler to the socket. It sends a KeyUpdate when the TX key reaches its
> record limit, answers a KeyUpdate with update_requested, ends the
> connection if the peer sends more than 8 KeyUpdates per second, and
> derives the next keys with HKDF-Expand-Label.
> 
> The record limit is 2^24 for AES-GCM (RFC 9846 section 5.5 allows
> 2^24.5) and 2^23 - 1 for AES-128-CCM. RFC 9846 has no limit for AES-CCM;
> RFC 9147 section 4.5.3 allows 2^23 records. ChaCha20-Poly1305 has no
> limit. The module parameter keyupdate_records can lower the limit.
> 
> The secret length must match the cipher. The SM4 ciphers are not
> supported: they need HKDF with SM3.
> 
> The module parameter keyupdate_request is for tests only and needs
> CONFIG_DEBUG_KERNEL. It sets update_requested in each KeyUpdate sent.
> 
> Signed-off-by: Martin Belanger <martin.belanger@dell.com>
> ---
>   Documentation/admin-guide/kernel-parameters.txt |  15 ++
>   net/Kconfig                                     |   2 +
>   net/handshake/Makefile                          |   2 +-
>   net/handshake/handshake.h                       |   2 +
>   net/handshake/keyupdate.c                       | 311 ++++++++++++++++++++++++
>   net/handshake/tlshd.c                           |  29 ++-
>   6 files changed, 359 insertions(+), 2 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
