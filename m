Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602687;
	b=q0S23XpVAk15tkldYrHfLUa0IWaJwPrZnHy1P2nYX95BaE0mS6s4Hez6GxpBfzIqTwHa
	 zxp4jL3mXhvQbhpnEN3lS78v+JQ+iAyF4jnhq4WPekF+Zw2iBIap0oq9MpGm9DaX1B1WQ
	 Kvln5j4WxUrEYnrVrfJmpPrhhq85ifluj6rbDK+4rKIL0H1OAb20AeDP6c4EotLJ7pt6V
	 MBXVEuQMlGJHQKG+ya3PypqkLtjzIEvqwBdmfErBnXnfXn2bTRm8qo6STA4cwgHN6AvQH
	 X72dSxkw7ppi98LGna6UKgEhVug6MwhRKx6nNofQzcYSiZkDcHhtTxdewRGiosEn29Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2VhW+zTR+pLaExcV7VZ5L6NjpOhxAKoENTHN4JPb/z4=;
	b=Z1EdPlWn5fjZM/F3wJ0GhNtDdalxrOMueX2/jYE3worrP2zE5Q8QhYNwjtC1/KvOn5RO
	 5noeYOQ4RqtIvQkfNXMlvDoNCdLAW0Y0hziE+yB6Zc+JyDCSy5qQidhBO8RmpHLkrGOuM
	 yQ+Iqj5S2LlsvZ7EOIdnzt0qS7ZCmU29nK/LFFUjJHHcmoCJedIyV1FXMAknUnnWI4qV9
	 V9S0G2rBGOEq3eIzHXwi0Gi/MiqSGx4hUnXtjyi0ZeJNZfce5KvG05lnPctXGjOK4Umfu
	 luQP/7h6aeXHYh6tEK/LtmFhM5ZtLvrBzyf3UWvjSK/IIp+DjeGP+b3PhiqqrvIMLoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4jMdg8a;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EA7606A33F
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 14:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84EA7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4jMdg8a
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b72a042330so5691857b3.1
        for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 06:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602685; x=1798207485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2VhW+zTR+pLaExcV7VZ5L6NjpOhxAKoENTHN4JPb/z4=;
        b=K4jMdg8aH1Hk9UdKm3ubkuioEOAOyEjhr970WNun0jXF7YpCFiMY81c9esFnX0QNZ7
         ILCbwp3iCfzcMeQLJWsDqtlUjGrQHJKUG7IXu/9Nm9J+FcWcy7Gj/bkaweNa7ERorz3u
         PkI9zye/UAtGYITf0wQHMnUkcq5VGX4c+u65rNO2XcbzCVFPeXrQ2OVETZw3NBL5VNwj
         G0Jh6wuzOMY0zfDJqS4bLE+tONhqBVAwFtYYY2QVQ9eH7aWJiicwZSrkF7BuoxF8nW6D
         2Tvsw82dj28ala8DKPHjnSoiqxkWmYE2Ft6U/VEyz7DH7m9k+5LVLxAhbQutcZ75k1YD
         GmGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602685; x=1798207485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2VhW+zTR+pLaExcV7VZ5L6NjpOhxAKoENTHN4JPb/z4=;
        b=NloygHbv4cYBdm4j7HDG9ObBEplydt00gYiU2ZxJbm6MuT+GPyq7wMEOQmXqHUh1yz
         DvNxFRmjysaK8BM/CVwN8t2Hii5qxoepQX522zykG1RDbaF5gdAq4a+WuU8RdESWOFfE
         9FoXp0/PiRumDreJJaBI/GOUMJPGa9FPildSLnzi0l8g33B2Vu1f6260TuYpX+kBwk5F
         RXe7kk6qDmYQdBBsL4jmFdczsiR7Qsf7ygeX5CAR7Rp8a5NchHkHVEwtYtZJfzFACCIa
         COYZP3wJ5a4bxQBfOJISW4Aa+Vd4i1Yszfbv0BZN7CW+N5JXReAvTTWlupyN/+/z1CWU
         9Pgg==
X-Forwarded-Encrypted: i=1; AL+hErHb6dMBVaA9UYa4fX95YMb+f6DlFiRVi2fCWoU5K9y3T6ngblH79eYkhBlCKGlaMDBHYtsc6ZEAQAKIR7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO+RYxh+iPd+1KXf7RG6SuOv48jvzcA1UqtglvInl2dora6LxX
	67jZdO1wcIiNfGpOZYBq5mpxc8/ZUhFjqlcrA3PZchgMIuKehtVPqw/+
X-Gm-Gg: AZFdTZcBjfxOnYwC/yzf90UfDMD0K9HI/tmzfa5jfmI4K1aQo6ei3e4LZVHlmacLIIu
	e+b76/9aXL2KEQhCEhoYWADVMpdgG+kwbgKvWDpDElNQeaAKbIjEhblQ8ZT4gbrOPaCifmrNgE6
	AFWDV3WF1hezhmtpkz/BVle1A7tNBOwbnGHfNSpMQCQ0uMCJSzi8BV0XCfb7SK/50zR8QZeDGSp
	FfakGAWJeTtYItGK7QukGXY1PDJ6HqlhBpnM2hwhOgw0/oYBZWRnqDNZEKwYdpwwJ/flyIaIZJH
	kW9K40iogx6UtHJDb4jKiFjkrlalEQzkctSzcfy637JIrGmtc3LIpYOYuwPMKoJa3IkCm+aGQ2z
	X+IuMME4mCj8AatOn9/xmNAKcVMtapCM8LlFog2CBNEIL1NCcgVehc/35T1nITzam2CUg8oPQSR
	gbLyIevTMm51x/So6UK8hxrp7weq9RyIlmfj0jSriPtSFowTDwHX9CGnLLhcN6xEz2f3CeiQ+EJ
	0nnVEtnonBJGbIn/b7pIMkY/8Nvxv4rs02JHe4NNqs8bCZt7j9Z5vp+/A30WCR0T3ZZzNJJIQwf
	McWMCxyAWn67MBlJeYgUJPN/3P8JpDg8BvEdgorVhMRZ4LzWvO+6vbf4BjsmSRUBHiOM1eOS3H8
	7VyNn
X-Received: by 2002:a05:690c:a08b:b0:8b5:27f1:6889 with SMTP id 00721157ae682-8b7d89e929bmr19481777b3.30.1797602685508;
        Fri, 18 Dec 2026 06:04:45 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a843394asm54257787b3.13.2026.12.18.06.04.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:04:45 -0800 (PST)
Message-ID: <1f533a4b-aa21-4afc-a17d-73f92afae3bf@gmail.com>
Date: Fri, 18 Dec 2026 09:04:44 -0500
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
Subject: Re: [PATCH RFC net-next v3 3/4] handshake: pass the traffic secrets
 in the DONE command
To: sashiko-reviews@lists.linux.dev, Sabrina Dubroca <sd@queasysnail.net>,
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
 David Laight <david.laight.linux@gmail.com>, linux-nvme@lists.infradead.org,
 linux-crypto@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261217-keyupdate-handshake-rfc-v3-0-e45efc101fde@gmail.com>
 <20261217-keyupdate-handshake-rfc-v3-3-e45efc101fde@gmail.com>
 <sashiko-outbox-277785@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-277785@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 08:29, sashiko-bot@kernel.org wrote:
> Does passing tx-secret and rx-secret over generic netlink expose
> plaintext traffic secrets to nlmon tap listeners before
> handshake_nl_done_doit() can wipe them?

HANDSHAKE_CMD_DONE uses GENL_ADMIN_PERM, which needs CAP_NET_ADMIN in
the initial user namespace. An nlmon device sees only the netlink
traffic of its own network namespace. A user who owns a network
namespace through a user namespace does not see the DONE command of
a handshake agent that runs in another network namespace.

WireGuard passes its private key the same way (WGDEVICE_A_PRIVATE_KEY,
also wiped in place in wg_set_device_doit()), with the weaker
GENL_UNS_ADMIN_PERM. Keeping secrets away from nlmon taps would need a
change in af_netlink for all users, not in this series.

> Can handshake_wipe_attr() mutate a shared sk_buff data buffer while
> another context is reading it?

WireGuard wipes its key attributes in place in the same way. The wipe
reduces the time the secret stays in memory. It does not protect
against a privileged tap, see above.

> Can traffic secrets remain unwiped in freed slab memory if generic
> netlink rejects the message before handshake_nl_done_doit() runs?

True for messages that fail validation, and for duplicate attributes.
The sender is the privileged handshake agent, so these are its own
malformed messages. WireGuard has the same limits. I will not change
this in the series.
