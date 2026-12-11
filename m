Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002809;
	b=Qt8AM5UJVxDi9dB8VuNda5HptorKUJ8NrZdLAB2oVvOEkScdi+6sCpfBkpsF8AuwyzuF
	 iWze0sn4ATIfpwBLEsj/6xsiguTb94+dIJtnWyvnlHUzy32E0hFafsX4m91l94wtNXexP
	 fg0ZPP7ODpHyJPhBlZ8x9/ufjVgAHoyCVs5pLHLbceiCGlNKu6HpPq8vRwsjCz7+ocFzJ
	 KVKv46O0d9WFHkT00n3+Njch6w1yZ1uuP+bBF4QtnLE8TVBZScY6dpW4UPc9gUkcI7ClL
	 CS6GkqE5aaEffRpmh1jfVNsH6R0EBfym+dxtxbGzeKDRWi2K3RPhNvKZFU1Ko1YX+Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=;
	b=SazDkiVQCKkdah1mUSWpYDVCKqQ+jPIa26dZpcDw3LitgpYUA3ipa7kh5dRzxDAiw0q/
	 Xl7Pf4kGfwTYAwc+6+CbFShN94o11vuo6hINIjr7Zkdv5ypkvmfevbeP9eYSG3WAR60nf
	 rzO1mckjIpdqcuVmj0jMJ6iMFZMJAXpdtapUFNqDjKKp8g35esktN2kD/jhNjsox35pv4
	 rT6PFT7R/4KHdU7rSMSHoR30m4fUiDG9040QAiQbiBPgp6MCS60FcauY5UgOYV9sEo0WB
	 ScMIZgRrNefXEfkqPrllkmfLmGsF4GWzS3hYQZt+MrWZ20Q7Lb2pmMNzNQeHO4eQraw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+GyoN1v;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3116606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 15:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3116606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+GyoN1v
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67da3aca3b8so375929d50.1
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 07:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002808; x=1797607608; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=;
        b=R+GyoN1v4PgW0vW8fWvQ7K437ZJWkq2mvCgVr+7qn4WjkJ3XdrhOD1GpqTs4KuWTL+
         N1VkbzP25uLCrgR+rRTDej5ShRfB0uEOLf32/oPjGaduHyIDNfFqYqnfsIKeb84wKIls
         3oaE5GnRND3J/M9l+O2gswpTUOZDm8iof9vydp9m38llAKiZ5Q99eiml7MnH8xi85X8b
         fMD37zRqSchmnERT7Ad3Q/xGFFRSTXYDiqtAktIDjVE6mX4xAKrUzp13N+cRd2p62WYz
         kiZnmFSJ7C+BQnlsRO5NGg1de8+rN2UQUJiIqZ9CycKGHX5dHKrqmBJgd10C91SXU5vz
         09hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002808; x=1797607608;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=;
        b=W5uOsHkwBskEpUocu2+OFAtZ6lpGMjshTJrHP95mkCfBi7aLEJgw5a1pXdU0hqYw3B
         Wcx0NO6cHmGWf2p2xIeWqvwqiiMC1pnPiPMlTvEY85LPnf0suQTyJzP47qW5NoaIL3yB
         SPLmA3mhNGQrHC9/9Vc30NUPk4utq/VE6c+mkDdW4s+UPTfzJekjTXKaZg7zp7SWMe65
         mdNoLCv0QHCSKa87wVAqccvRSa1d91PKPGQ+UeO5QZvieie74WW5x/LPH6zLA9VTOX6L
         t4G8cHhLvFqbgtY3+HGK949HkCJeJ/mP4cIaCLlYhA6wJq0k3xUDv078XyJ0cJ2GgU+j
         rPoQ==
X-Forwarded-Encrypted: i=1; AL+hErEilkpGPmWA1zGD+45BFEDuVioCPWuZ4ORbpMf8WWOUuszdqsLopBMQTUeRtBEAcHTiJYVhNUapuMkntHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFF0LoIZuVqEEPyLBsI484b3erGE2QEmG359HUx12575TPa3v+K
	GP7wOMslY8jUXJW7DWui5RjPV+ZmpW9NDpPBXw4vmgJf2WQ0IF9XqruE
X-Gm-Gg: AZFdTZdFzWvh79jT9D4lbo21XKjPxb/xSeZMpT7KrRetrbHDGWtff7H4LqIinGtAlAb
	NXjlpHD+2vZxz4uG3l6rtlQHxO7+Mdi12lPhpVis3ENH1TrgGQwMVRcZD7pvgsedLGrfctgTjTo
	q7C9carTpleihkyW40o714JfHn30idVxSn93S2Paq5h2IOl1aAh/JuBC2B05s52ccFDSQYNiZ0A
	qHkX5WfDDNQ/ELpFOndu+McH63IbH97SnHOtkl1gIrqkr37exDVTQsH6Ao/Ae2qSXEAfGkpLm2v
	cvSpe1xoWPZWrmnwRdJPCgfQIyac27Veuy7rr2VNktU8nKIhyL7JD4eDjeIGy3iC8gfSwSNsYJg
	MnedMbdhlBQdyOb+tXQLCKeQ09SwvYVu0TNkg0RbcOgVJxQQWI6EAAFTP4ssD1jrrW3t8pGTaV6
	n1KDfnRwTAIDFbQFfn3nkQBVDe2NV3mOehsqR065Ct0EZhJEW+gFsxF5tdtZB2aoanxJqVsXmmv
	yn1EdpYcVfRyqGLlGWwpdH5z9IDni58m12ykZBWAhrorPcD9RZm/hgAQPQD4XRgl76TtQ5lZjrl
	N/JA2qwKp124BDwIPTT6yOmawpeprSV7uh59wYOz62DXGWkijUlyjDKp
X-Received: by 2002:a05:690e:4797:10b0:679:f97f:fdf6 with SMTP id 956f58d0204a3-680501036f7mr1163989d50.66.1797002808031;
        Fri, 11 Dec 2026 07:26:48 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebd31fbsm11847187b3.30.2026.12.11.07.26.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:26:47 -0800 (PST)
Message-ID: <d66f2e9e-e29c-4238-8e96-b9be01ded28a@gmail.com>
Date: Fri, 11 Dec 2026 10:26:46 -0500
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
Subject: Re: [PATCH RFC net-next 1/4] tls: move the key install out of
 do_tls_setsockopt_conf()
To: David Laight <david.laight.linux@gmail.com>,
 Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Cc: Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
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
 <20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
 <20261211151111.4f0c9007@pumpkin>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261211151111.4f0c9007@pumpkin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 10:11, David Laight wrote:
Hi David,

Thank you for the review.

> I also think you could kill the 'update' flag by making the caller pass
> crypto_info == NULL (or have I misread the code?).

You read it correctly. The helper uses crypto_info only for
tls_set_sw_offload(), which already takes NULL for the first install.
RFC v2 will drop the 'update' argument: the caller passes NULL for the
first install and the new key for an update. This also removes the
int/bool mix.

> This line isn't long enough to need splitting.

On one line it is 84 columns. The block moved unchanged from
do_tls_setsockopt_conf(). Without 'update ? :' it will fit on one line
in RFC v2.

> That code could go inside the other 'if'.

Agreed. RFC v2 will set tx_conf and rx_conf inside the tx and rx
branches.

Martin
