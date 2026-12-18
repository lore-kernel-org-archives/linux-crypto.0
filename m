Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602772;
	b=YrpYWhZYHfvak77aei3lHFEQ9Eujtaq2z11auL3IqzG0WG5dTVCZ+1cnIlMUra6AtR21
	 AsQ3vyzS5DaEbJC/UyPAv235VICn+m78qI3NHnZU/hbskNRufMJo9/4ktFUQsGJm+Pgow
	 1rdC//SYBy9090+BRtt5vlIb5VD8A96QPiDfj72eK5MjuJRBS1m2AztSmJiJCEvwdNTFd
	 Abn37mZeqxI2XH5EqvhqCGkCqtqQaMLGKkJ/MP7kZ6QHLhUmJARnqU+/H2iHXemimTqUR
	 o7UNVEACbVs3aHJpfpQ2m/sWKtaqrA2iiC/pzr5NB0xDX2yqdhAHyqUjGCc2oMe3U8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VvZE4m9Ke14U8OHzNmHsryY3u/ROZesvkC1yBhllcZ4=;
	b=Wn59TTUD9xZgbU1lePCrwbd0KSAQMCQWWpnyNeZeN+XM+0O/uHjPBQLOZauoMqmwqqFG
	 K9876tXzz7MkB03ef8clEr8Ge0N65XCMc5sv1onIuvpXNoqiJ0IlI1Sy66+seBToMyCzj
	 U3SpARF9OB/9EhK+pn6D0NgCxcNxUHuxziwgTvaXXgzCISGv2S+yDa0eLc4QRKyQ/WJU4
	 dP5p3wkb8bGfaYsUEi2ybaWVwG8+rVTitDCauq+VsWP+4c0scqhsF1nazdcGOark71wWp
	 KLHxWwIndPvGaD7eWn8AJb1jxaLYgiyr/QpFjEn6XjaEKaULksSN9XwfB2zFaRc88Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=blXkFFYv;
	arc=none smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C683E606A32F
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 14:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C683E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=blXkFFYv
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b7f2d4fe24so2393787b3.0
        for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 06:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602771; x=1798207571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VvZE4m9Ke14U8OHzNmHsryY3u/ROZesvkC1yBhllcZ4=;
        b=blXkFFYvlm2ks1wIr3xl9G3UlbSHPnPWsprPUQLt+3X1chccL8hOfLs6FodVrW09Qo
         GuacTUSYzjP551Z8Z+ocxSUUjRkFhufYtyY/O0mobIW4GuktCF7apbyF5gK0T1QIio1p
         lZTclgLQQMspKsq511uFkczVCWtjRnKFi8CfZW/1BJR4JqCpWpLBLsUOO25UxDDercdY
         IgPNKRcjwqG6UVfIBCMVCr8kdheh97Vdl40dxW5ThAJrPJ491Vy/XwgKziVg71nngJet
         XGyIP1gtH7ODwfhd6pyP2z1y3FQeE7xNJhZu7n+xG6tyAl6B2EXWYFf1NGNnPsGa222z
         26uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602771; x=1798207571;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvZE4m9Ke14U8OHzNmHsryY3u/ROZesvkC1yBhllcZ4=;
        b=s9fkN+5AcYoDtF81EzUQ6/e/T1mv2GcJm/UCEbM70Z1IZ05r0L93xauBHqFa4PffaD
         5PNuoff/wBQBf6M55ptxZXE+fmSpgPhZzSCfIoCylUD56zdBw0gG9fHG8+C7isOmUdMd
         nlPjHHThh+vlUQZGhbwI1r/6+MRreKCj58qjTuiijiC4v5q6HBxXO56uvVdvyLwPBF8B
         8zs3+ptdQ97XFDkvAqFeSApB4Dh7gxOkYoRXNaooZkducpsS6Q7B2Lmwl0Y7TUnHtv3G
         dCDOZyQU/oGcOAX/lemviPK4LsHfy3+LY/kGl0TzCUusrpiLktUEit6/4NYWxe9IlJRp
         Mv5w==
X-Forwarded-Encrypted: i=1; AL+hErHiSH0+TqYDj+oic6N5i5OZtyBlksh9PyHfZz9zT7GuooXraJ8SCy0vu0LqSWptz9z/mappZiyXp5hs0bQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNZ2kdIRwmccVD2MJ68WsRYwkTXdTwBVwBJEObHfu/XozmDrBS
	39lujyLdG2R0YOAwvOuUkvszG6chkgTWwXTSGA0SbFG6j0biAYgWHfgb
X-Gm-Gg: AZFdTZdYN9qjjmEOMkJJFVwSpTppqHd+7D5VwsoMdvXzP73padcWC/yMiMEMztCEEnJ
	CmhOZBVawnDND27vKkx9f2qf5rZn3qoHpW8pOcLYR63JSrrAjnfha3UYolN91XEUOjGibIgk3c7
	JmjCbsAHftHuwTV1M49njAzvXJTR0L4tui8Uwq/bR/iTjAAJC53GPurQ9BZq3AMOIQF++TLvH1M
	XU6tIz05/2tQTxuDGuHidsp3dRngqZhFwvD6yxrYveXRIDbEYYTAGtTPppEvRu4r59tE5DTMYh+
	97PDHJnPzuh27kFRO/ldXMS1t8Tfp+5O/rdCmPwTgZNBhba1rYEr1byr2ThZgWbt/8jFU3L9UbN
	r3te9rheWizCy4dZd4cNIxpwfw0+u6ovOazDe6EOvornEyLIqqqBvbkt7vDVemPEzh90HhxeOwk
	/QxZ83i6GG22xF6K/urItQzQfAL7HxkqJH7p0N0Kl+QaKLf1N28TizHRdhcZqDrP3V2rkb23FGb
	GeBv8T1mBKbws5CymmsIMuvACRnWKSIcgAP6jeQAWVTqu8p2zdVPrP+mH+bY2XeWV/k8LH9tOZv
	QvqlOtmn/J/utzK6IlwpBrrJRKX0NNVqmYf9hUoIsanG9kBgL3j+mnjYX2Zl3KjvBZXJBPnXh33
	Ceg==
X-Received: by 2002:a05:690c:e155:b0:8b4:f6c0:c80a with SMTP id 00721157ae682-8b7d8a177dcmr10971747b3.79.1797602770809;
        Fri, 18 Dec 2026 06:06:10 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430cb7sm54575407b3.10.2026.12.18.06.06.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:06:10 -0800 (PST)
Message-ID: <65823af1-620a-4dc6-b704-2f38ea5f758a@gmail.com>
Date: Fri, 18 Dec 2026 09:06:09 -0500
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
Subject: Re: [PATCH RFC net-next v3 4/4] handshake: perform TLS 1.3 KeyUpdate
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
 <20261217-keyupdate-handshake-rfc-v3-4-e45efc101fde@gmail.com>
 <sashiko-outbox-277786@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-277786@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 08:29, sashiko-bot@kernel.org wrote:
> Does hs_ku_rx_record() handle coalesced or fragmented TLS 1.3
> handshake records?

No. The cover letter lists this as an open point. Mainline
tls_check_pending_rekey() also looks only at the first byte of a
handshake record. GnuTLS and OpenSSL send a KeyUpdate in a record of
its own.

> Can handshake_keyupdate_attach() wedge RX if a peer KeyUpdate was
> already received before HANDSHAKE_CMD_DONE runs?

Yes. v4 will refuse to attach when key_update_pending is set.

> Can READ_ONCE(keyupdate_records) race with sysfs updates to the
> module parameter?

Yes. All limits that the parameter can lower are at most 2^24, so v4
will make it a uint.
