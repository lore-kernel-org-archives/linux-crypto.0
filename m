Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746375;
	b=hSg+YBuUqmWiIL1f2Lf8Zpxvbf+lELt2z2UVCDJg95P44Z1DlgE5lcK2Q0eM0bzASC3N
	 2cM2CjcPcvjQHc7PpGqFiVkl0kUL2z0HPs+3MNhI+VfQAEZTzRJBOjqkFHQps9mZeIXDe
	 /Y1WDOEbuHQpOiRw3POigOQIdf+RfwpHRt3sgmi5zs9qdFWtfIFtHLJmuPkqnHqNvE+zr
	 Od7slWkdEVxbXJceHDKuMWIoO7/W5VFWCak4KnkGoPHpM9VR9p9/uuBbfqblTGGlj2B50
	 iylFbY3Jqb7Z/Z7GcjG4jkZZYf3iHi/XH6TL1U/l8KuzzJBtPW0510C8xqE8yfkCrpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/5v5IYbxznowM4N/hjQqoWNBAIsHLC238BsjhTvk66E=;
	b=alSf5QLD0ZgocOV+zRw9J5fPZvjDnZpUOkG+lp/Kzuze0YuTti4grQKDPC0RQPaS5VUh
	 X/UnAxbNPYA7yLFAIRZA67WAgORLq3KNj6ESXXkurow1MnqdlL0TpFl6/8IvlSe6Sdy3b
	 cA37VJ0FqcxiD1UfvdhMUPhtFtNJ0yDEZf4BQyq+mdH0kgQI2UbxX6YvpJznESiAFgl1i
	 itpWXLQVDbxmiKcKLCEVui6n7bqg/3tUIRqtibsXAJ002zTuMo0jc9CQkYUP+GU4KTD1r
	 lFjmlt/5vCJDSlUUFZ+Nl8+fEqCsUjrJGNU2R1kuCyYRa8NsolS7ax9X/VolNNqZiaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDPisUlv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D55606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 19:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDPisUlv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BC241F000CA;
	Thu, 31 Dec 2026 19:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746374;
	bh=/5v5IYbxznowM4N/hjQqoWNBAIsHLC238BsjhTvk66E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CDPisUlvZGo9YFH86xCZ9A+CPwXzc09JQ7uxA7+Jrs36J6Co/IOw8OnLrG/EkpvnP
	 BNO2ze9b9UwHdL/y8Y5Uy0I1AAmfny3PNvDegSxbta/p/Nb3Zo3XpDNUNbdkuORE6Z
	 eV/moZPG2QluAyL0UHtJ3ebQPjwnIL2gsW95kwTI0FMEzTNiML3TbcoI9og4frPnjL
	 D0x69wDgicm5F//9zPxV0OuCJ49vbveXHLSjKgVovElCN5KWyCWTn+ZHT89rUFQtgy
	 qap3zK86xDhg9IDWh3f0zwTTUDyC24XtQj4ddJJEjeYjjNOVyD/ZtvYK5F/3DrsGPC
	 hefPrMeEV41kg==
Message-ID: <sashiko-outbox-294185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] crypto: Account for netlink framing in dump size
 estimate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohamad Raizudeen" <raizudeen.kerneldev@gmail.com>, herbert@gondor.apana.org.au
Cc: davem@davemloft.net, linux-crypto@vger.kernel.org
In-Reply-To: <20261231193424.39466-3-raizudeen.kerneldev@gmail.com>
References: <20261231193424.39466-1-raizudeen.kerneldev@gmail.com>
 <20261231193424.39466-3-raizudeen.kerneldev@gmail.com>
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
Date: Thu, 31 Dec 2026 19:46:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: crypto_user_rcv_msg() inflates whole-list
  min_dump_alloc
--

commit debf706ec8b85c0c1c040e1eecfe3785599c3bf4
Author: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>

crypto: Account for netlink framing in dump size estimate

This commit adds crypto_dump_recsize() to include netlink message and
attribute headers in the per-algorithm dump size calculation and uses it
in crypto_user_rcv_msg() when computing min_dump_alloc.

> diff --git a/crypto/crypto_user.c b/crypto/crypto_user.c
> index cf7c5382d27c2..da7db434eb67d 100644
> --- a/crypto/crypto_user.c
> +++ b/crypto/crypto_user.c

[ ... ]

> @@ -431,7 +444,7 @@ static int crypto_user_rcv_msg(struct sk_buff *skb, s=
truct nlmsghdr *nlh,
> =20
>  		down_read(&crypto_alg_sem);
>  		list_for_each_entry(alg, &crypto_alg_list, cra_list)
> -			dump_alloc +=3D CRYPTO_REPORT_MAXSIZE;
> +			dump_alloc +=3D crypto_dump_recsize();
>  		up_read(&crypto_alg_sem);
> =20
>  		{

[Severity: Medium]
Can inflating min_dump_alloc here cause MSG_TRUNC regressions for
CRYPTO_MSG_GETALG callers?

netlink_dump() treats min_dump_alloc as a hard floor that overrides
nlk->max_recvmsg_len, so the dump skb can exceed the caller's recvmsg()
buffer.  Dumping 11 skciphers into a 4 KiB buffer now requests 4180 bytes,
triggering MSG_TRUNC in netlink_recvmsg() and dropping trailing records.

Because a single record is at most 380 bytes (well below NLMSG_GOODSIZE),
summing the whole crypto_alg_list has been obsolete since commit
0ac6b8fb23c7 ("crypto: user - support incremental algorithm dumps").

Raising the per-algorithm estimate also lowers the threshold for blocking
GFP_KERNEL skb allocations above PAGE_ALLOC_COSTLY_ORDER (order-4 at 86
algorithms instead of 93, and order-5 at 172 instead of 186) with no
smaller-order fallback, increasing the risk of -ENOBUFS under fragmentation.

Leaving min_dump_alloc at 0 and removing the crypto_alg_list walk would let
netlink_dump() start at NLMSG_GOODSIZE and scale to the caller's buffer size
via nlk->max_recvmsg_len.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231193424.3946=
6-1-raizudeen.kerneldev@gmail.com?part=3D2
