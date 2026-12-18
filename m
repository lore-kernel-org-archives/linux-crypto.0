Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600553;
	b=RTp0A6MzQP888WHCV/Lr3yMuaJL5FNgnooocZAwunzTjeqJQisAwCB72sANYK5H/1Z09
	 M0aay4eRGE2NzyLxo/lhddCfS7EnqbuoD67SEWGQQOi4Sj5bGE2E8X7IhkZXwLtURvUGR
	 sh+v8jC7fxoQlY0zLd7jMbknFmbB+hxLn9drCMd5FbyO7ZEclbJ/6DEGmGe8kaR+LRRvj
	 VXuynePudflT2zL9OoKYawfEkkHBSQYPG5SYEJ3C8mTUzw/iJHpzDMY1BxrIagdE8Jry8
	 82k0FzvyMvTDQ8mLQvciPx8jM8n1oEIjpJmONt+Bqs+Zxoolw3AtNrRKZ2NbhVG40uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L0vKUTaz56ehT6YdE0MgWRmnxQIwp6jq0BqEEYNspkQ=;
	b=OPsPMTfuN+BUtDiiSjEgaeX1UmMbzgMTVhlmWCQ2hQr7LbKLPAnQ0SMtFvHvIOdVstrH
	 ukRcsRIf3Gn8TG3Y0e3VoEnie9ZY2ceZEhD57N14X0JpinEHQ4q0m3+8HwfWpkju7pZT9
	 htldRsw03OBp+Mzdv2BtFaRqjo+dH7FPo7XZII4xOFL28CU9UGXoxES4inMjYxnxHoPNz
	 GUfzUPbQaaezZtiZpGouqe6CNzaibicBgWNzOSCLi+r2YM/ub7Mh+hAH5PexJup3e1ioq
	 kcV57wWoBQehVvze+GnaMwklUBxq5NW4T8WSufPEDsGuGHt9qI07SK25xxq36Lr2IHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgTSL+2L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E4F606A32D
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 13:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgTSL+2L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 700551F000DB;
	Fri, 18 Dec 2026 13:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600553;
	bh=L0vKUTaz56ehT6YdE0MgWRmnxQIwp6jq0BqEEYNspkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dgTSL+2LakELHiWLdZe7xYUZh4Nic1cXkrdQMPGy+F0zaXQzoBwhy8yE/vRXq8AXQ
	 EwRB1uFmIqV5I7PYpWCQEWtSFCxWA+ujFCnVkq5qvSJ+zZgR4Ra1CAo72RYZuNDGHk
	 Ts7Z509c+Kxaw9qgLay+2Ki7TEzLJKTOQEgIv2KiiNA5s/ml/Pbxg1GeHbTsfOj+SM
	 ad9PpNlZ17+o3V02ceGnQVJmVmh47eDi3bN5fNvoPTWTzcKifM17HphgjGXMQ22swc
	 T9gl+AQ8kgvv7pNwDJSOln4jbfch5KmRaP81Y2o8WwCoXphl0iEsrF97yT8gvGbbCZ
	 +Y4h3CuVLIY/Q==
Message-ID: <sashiko-outbox-277785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v3 3/4] handshake: pass the traffic secrets
 in the DONE command
Reply-To: sashiko-reviews@lists.linux.dev
To: "Martin Belanger" <martin.nvme.dev@gmail.com>, "Sabrina Dubroca" <sd@queasysnail.net>, "John
 Fastabend" <john.fastabend@gmail.com>, "Jakub Kicinski" <kuba@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>
Cc: "Willem de Bruijn" <willemb@google.com>, "Donald Hunter" <donald.hunter@gmail.com>,
 =?utf-8?b?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>, "Hannes
 Reinecke" <hare@kernel.org>, =?utf-8?b?Q2hyaXN0b3BoIELDtmhtd2FsZGVy?= <christoph.boehmwalder@linbit.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Ard
 Biesheuvel" <ardb@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Alistair
 Francis" <alistair.francis@wdc.com>, "David Laight" <david.laight.linux@gmail.com>, linux-nvme@lists.infradead.org, linux-crypto@vger.kernel.org, "Martin
 Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261217-keyupdate-handshake-rfc-v3-3-e45efc101fde@gmail.com>
References: <20261217-keyupdate-handshake-rfc-v3-0-e45efc101fde@gmail.com>
 <20261217-keyupdate-handshake-rfc-v3-3-e45efc101fde@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:29:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] handshake: handshake_wipe_attr() mutates cloned skb data in
  place
- [Medium] handshake: plaintext traffic secrets exposed to nlmon taps
  before wiping
- [Low] handshake: incomplete secret wiping in handshake_nl_done_doit()
--

commit 96fd355e6f64af3859917ccd54aa07f002fc6f74
Author: Martin Belanger <martin.belanger@dell.com>

handshake: pass the traffic secrets in the DONE command

This commit adds the tx-secret and rx-secret binary attributes to the
HANDSHAKE_CMD_DONE generic netlink command so a handshake agent can pass
TLS 1.3 application traffic secrets to the kernel, and wipes both
attributes before returning from handshake_nl_done_doit().

Link: https://lore.kernel.org/r/20261211-tls-session-tags-v4-0-849356f6c73c=
@kernel.org

> diff --git a/net/handshake/genl.c b/net/handshake/genl.c
> index 26e3efec64ca7..245cf0875de8d 100644
> --- a/net/handshake/genl.c
> +++ b/net/handshake/genl.c
> @@ -18,10 +18,12 @@ static const struct nla_policy handshake_accept_nl_po=
licy[HANDSHAKE_A_ACCEPT_HAN
>  };
> =20
>  /* HANDSHAKE_CMD_DONE - do */
> -static const struct nla_policy handshake_done_nl_policy[HANDSHAKE_A_DONE=
_REMOTE_AUTH + 1] =3D {
> +static const struct nla_policy handshake_done_nl_policy[HANDSHAKE_A_DONE=
_RX_SECRET + 1] =3D {
>  	[HANDSHAKE_A_DONE_STATUS] =3D NLA_POLICY_MAX(NLA_U32, MAX_ERRNO),
>  	[HANDSHAKE_A_DONE_SOCKFD] =3D { .type =3D NLA_S32, },
>  	[HANDSHAKE_A_DONE_REMOTE_AUTH] =3D { .type =3D NLA_S32, },
> +	[HANDSHAKE_A_DONE_TX_SECRET] =3D NLA_POLICY_MAX_LEN(48),
> +	[HANDSHAKE_A_DONE_RX_SECRET] =3D NLA_POLICY_MAX_LEN(48),
>  };
> =20
>  /* Ops table for handshake */
> @@ -37,7 +39,7 @@ static const struct genl_split_ops handshake_nl_ops[] =
=3D {
>  		.cmd		=3D HANDSHAKE_CMD_DONE,
>  		.doit		=3D handshake_nl_done_doit,
>  		.policy		=3D handshake_done_nl_policy,
> -		.maxattr	=3D HANDSHAKE_A_DONE_REMOTE_AUTH,
> +		.maxattr	=3D HANDSHAKE_A_DONE_RX_SECRET,
>  		.flags		=3D GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
>  	},
>  };

[Severity: Medium]
Does passing tx-secret and rx-secret over generic netlink expose plaintext
traffic secrets to nlmon tap listeners before handshake_nl_done_doit() can
wipe them?

In netlink_unicast_kernel(), netlink_deliver_tap_kernel() runs before
nlk->netlink_rcv(), and netlink_filter_tap() allows NETLINK_GENERIC.  On an
nlmon device, synchronous capture handlers such as tpacket_rcv() copy the
unwiped attributes into userspace ring memory before handshake_wipe_attr()
ever runs.

Because handshake_nl_family sets .netnsok =3D true while HANDSHAKE_CMD_DONE
requires GENL_ADMIN_PERM (CAP_NET_ADMIN in init_user_ns), an unprivileged
user owning a user-namespace network namespace can create an nlmon interface
via RTM_NEWLINK (CAP_NET_ADMIN in net->user_ns) and attach an AF_PACKET
socket (CAP_NET_RAW in net->user_ns) to capture the traffic secrets and
decrypt the kTLS session.

> diff --git a/net/handshake/netlink.c b/net/handshake/netlink.c
> index 73b8314d9010c..fc4ce822cbf7b 100644
> --- a/net/handshake/netlink.c
> +++ b/net/handshake/netlink.c
> @@ -130,6 +130,12 @@ int handshake_nl_accept_doit(struct sk_buff *skb, st=
ruct genl_info *info)
>  	return err;
>  }
> =20
> +static void handshake_wipe_attr(struct nlattr *attr)
> +{
> +	if (attr)
> +		memzero_explicit(nla_data(attr), nla_len(attr));
> +}
> +

[Severity: Medium]
Can handshake_wipe_attr() mutate a shared sk_buff data buffer while another
context is reading it?

For standard netlink skbs, __netlink_deliver_tap_skb() clones the skb with
skb_clone(), sharing skb->head with AF_PACKET readers on an nlmon device:

CPU0                                CPU1
netlink_unicast_kernel()
  netlink_deliver_tap_kernel()
    __netlink_deliver_tap_skb()
      skb_clone(skb, ...)
      dev_queue_xmit(nskb)
        packet_rcv()
          __skb_queue_tail(...)
  nlk->netlink_rcv(skb)
    ...
    handshake_nl_done_doit()        packet_recvmsg()
      handshake_wipe_attr()           skb_copy_datagram_msg()
        memzero_explicit(...)           <-- data race on skb->head

Because handshake_wipe_attr() writes directly into the incoming skb linear
payload without checking skb_cloned(skb), it causes a data race and torn or
partially zeroed payload bytes in concurrent nlmon or multicast readers.

[ ... ]

> @@ -160,8 +167,14 @@ int handshake_nl_done_doit(struct sk_buff *skb, stru=
ct genl_info *info)
>  		status =3D -(int)nla_get_u32(info->attrs[HANDSHAKE_A_DONE_STATUS]);
> =20
>  	handshake_complete(req, status, info);
> +	err =3D 0;
> +
> +out_put:
>  	sockfd_put(sock);
> -	return 0;
> +out:
> +	handshake_wipe_attr(info->attrs[HANDSHAKE_A_DONE_TX_SECRET]);
> +	handshake_wipe_attr(info->attrs[HANDSHAKE_A_DONE_RX_SECRET]);
> +	return err;
>  }

[Severity: Low]
Can traffic secrets remain unwiped in freed slab memory if generic netlink
rejects the message before handshake_nl_done_doit() runs?

In genl_family_rcv_msg_doit(), attribute allocation and policy validation in
genl_family_rcv_msg_attrs_parse() run before ops->doit().  If validation
fails (for example, one secret exceeds 48 bytes while the other is valid) or
allocation returns -ENOMEM, handshake_nl_done_doit() is skipped,
consume_skb() frees the skb unwiped, and netlink_ack() copies the unwiped
payload into an error skb unless NETLINK_F_CAP_ACK is set.

In addition, __nla_validate_parse() overwrites tb[type] when a message
carries duplicate attributes, so wiping only info->attrs[] misses earlier
duplicate secret attributes in the same message; iterating over the
attributes with nla_for_each_attr() would cover all occurrences.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-keyupdate-=
handshake-rfc-v3-0-e45efc101fde@gmail.com?part=3D3
