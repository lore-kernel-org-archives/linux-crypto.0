Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513811;
	b=Z7GMUdL1JvQfFBHIA4UcYsWsxq4qbtEYX1pnBE25Kd20zMnKeaVbPgKBqb4WBDfUADKe
	 t3TTK7H8fpE6I15oAd8QNYW9FyAV2f+oRYaLC5gnuCh7y4m8Z5Tiyf38Z08RzW4qXUxai
	 alVrLbbubf3nhjaxxd3CtDi+XO1Bg1RuBRKh83ZxQ1W7UOIc2tdIq6x0fvW2u1SVQXDQ7
	 DQVummf2rbOCwecHlhAVQPqARYb9Igii2HV1Bz0vIUj/Y4aR1O2HEkGpzCzBgiwdL66gs
	 vnzBfTEzhdtr1uKJ7ocBBoO0I0wC8sLzml9hHuNgMvB8O+PX98slZbkUu+0lxwV3TUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nYySqObPu2adZhPVVY5yjCGR3pS/trlmqg03sxRTtHM=;
	b=JYMB2ObfTP8Q5bdh4jgVSZdxg6TuuK1YnLvdqIyDzrgIB6Ih7m370HlawNc9XG4i8gJ6
	 iKlIHrhpgAtlgQPcnLFzN7CfUlvP8xVH/aLag+yttAejR5l1084syssWqDXEpqRrrN30D
	 Y1SuAZmfJbFPKDOEh/XvGbwMVOpWmXQupSplSmU7QpRXUgU7G9O/g1YdkCEeF9XrxBxAJ
	 Apvpslwxdv2/93NSXdaFUzaF2gzmUcNsH/QOPL8dqBGKMv3htP/uI2o6l2bVCS1D8ZBti
	 NyCC+cB5AZeqgzBULoUsITPPSpXF2yDISoNqi0Qi99tCkAt7wTh47nBbqiuScvu2uGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKJXs6G6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02317606A331
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 13:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKJXs6G6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDD471F01565;
	Thu, 17 Dec 2026 13:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513810;
	bh=nYySqObPu2adZhPVVY5yjCGR3pS/trlmqg03sxRTtHM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aKJXs6G6W9DUPyyMQT5wEs/9gFvp9uU7BOQhU83RKOoGlx4hdpyJT8Fp6Fk++QHmg
	 BxS7diY/kjVXxyGLJBtV7+5be/4UpWbHLJcLebjnVfawmZ+FYfK3Hvtp+lHytnyyjn
	 SxShWFONm2EQkK/DJOlOxnqfGgDvN8v6HH1mH+BIucn+TXMTY52eXcVhP2PaRHLFx5
	 02rN8hk0WCScVvL9A5oeIHdvwBcZJa0D/bpYhJpkWv7GR5zOBYCpIGMlF9+IdSlJ2t
	 ovwvzrC0oUrvYfXhuC3Q9rn390LkFy3GrBFRRj2aD6/3Ab57YUATjWOMu++0aMPAZZ
	 od/v9WL/mPIUA==
Message-ID: <sashiko-outbox-275346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 3/4] handshake: pass the traffic secrets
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
In-Reply-To: <20261216-keyupdate-handshake-rfc-v2-3-02e4ea588eca@gmail.com>
References: <20261216-keyupdate-handshake-rfc-v2-0-02e4ea588eca@gmail.com>
 <20261216-keyupdate-handshake-rfc-v2-3-02e4ea588eca@gmail.com>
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
Date: Thu, 17 Dec 2026 13:23:29 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] handshake: handshake_wipe_attr() mutates cloned skb data
  without checking
- [Medium] handshake: plaintext traffic secrets exposed to nlmon taps
  before wiping
- [Low] handshake: incomplete secret wiping in handshake_nl_done_doit()
--

commit 25aa738fec46f6b2d96369b9b4e7f842d50d6ca5
Author: Martin Belanger <martin.belanger@dell.com>

handshake: pass the traffic secrets in the DONE command

This commit adds tx-secret and rx-secret binary attributes to the
HANDSHAKE_CMD_DONE generic netlink command so the userspace handshake agent
can pass TLS 1.3 application traffic secrets to the kernel, and wipes both
attributes before handshake_nl_done_doit() returns.

Link: https://lore.kernel.org/r/20261211-tls-session-tags-v4-0-849356f6c73c=
@kernel.org

[ ... ]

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
Can an nlmon tap capture plaintext tx-secret and rx-secret attributes before
handshake_nl_done_doit() wipes them?

netlink_unicast_kernel() calls netlink_deliver_tap_kernel() before
nlk->netlink_rcv() dispatches handshake_nl_done_doit(), and
netlink_filter_tap() allows NETLINK_GENERIC.  A synchronous listener such as
tpacket_rcv() copies the unwiped payload before handshake_wipe_attr() runs.

handshake_nl_family sets netnsok =3D true while HANDSHAKE_CMD_DONE requires
GENL_ADMIN_PERM (CAP_NET_ADMIN in init_user_ns), but rtnetlink_rcv_msg()
only checks netlink_net_capable(skb, CAP_NET_ADMIN) to create an nlmon link.

An unprivileged user owning a user-namespace netns can therefore attach an
nlmon tap and capture traffic secrets sent by a host-privileged handshake
daemon servicing that netns, allowing decryption of the kTLS session.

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

[Severity: Medium]
Does handshake_wipe_attr() race with concurrent readers when skb is cloned?

netlink_unicast_kernel() calls netlink_deliver_tap_kernel() before
nlk->netlink_rcv() invokes handshake_nl_done_doit().  For an active nlmon
tap, __netlink_deliver_tap_skb() clones skb with skb_clone() so an AF_PACKET
listener shares skb->data while handshake_wipe_attr() zeroes it in place:

CPU0                                  CPU1
netlink_unicast_kernel()
  netlink_deliver_tap_kernel()
    __netlink_deliver_tap_skb()
      skb_clone(skb, ...)
      dev_queue_xmit(nskb)
        packet_rcv()
  genl_rcv()
    ...
      handshake_nl_done_doit()        packet_recvmsg()
        handshake_wipe_attr()           skb_copy_datagram_msg()
          memzero_explicit(...)           <-- data race on shared data

Mutating skb->data in place without checking !skb_cloned(skb) violates the
sk_buff ownership contract and causes a data race with torn payload bytes
for concurrent tap readers.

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
Can traffic secrets still remain unwiped in freed slab memory on error or
when attributes are repeated?

genl_family_rcv_msg_doit() runs attribute parsing before doit().  If
validation fails (for example, HANDSHAKE_A_DONE_STATUS exceeds MAX_ERRNO),
handshake_nl_done_doit() never runs, leaving the request skb unwiped, and
netlink_ack() copies the secrets into an error skb without NETLINK_F_CAP_AC=
K.

Separately, __nla_validate_parse() overwrites tb[type] when an attribute
appears more than once, so wiping only info->attrs[...] leaves any earlier
duplicate tx-secret or rx-secret attribute unwiped unless the message is
walked with nla_for_each_attr().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-keyupdate-=
handshake-rfc-v2-0-02e4ea588eca@gmail.com?part=3D3
