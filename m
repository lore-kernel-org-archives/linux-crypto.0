Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285006;
	b=s8AFhteQRmEpGDZ490+536HR0NaMmRuuElGfer9VpZW+x+Njti3JsX5v5x0bhkAHDR/v
	 sn0/jx0nKBlzQtnE79MFjfkv/yygmo4e/x6fXgjO9sWqAlTw8dHPfUSJvCedcnRLv0lc1
	 tNCECMNUGN2eC+CF14a15fkv6o4BuSBcoStBZluSAnyWFEo3rqdXRzqXoNamqNQK5UUOS
	 eSgTCt+jfkDks3mvbq6i/+3MGSlQZkD4uXFshywtAPBBIqFIqvamOfLOpH+fwHgTY0wkn
	 JICYNwTrh+Z331fgaNn15X67pXTvfNx2Q4RQ2RfJKvCvuRsyH7H0UvQxzt28suUt22w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mDSnLYbme33YIR8ZYcaKfawWgilszP97sD8uGpqETnM=;
	b=ZkG6s6UBNSbMVWXyvgXK93OcAecQE//Noh9gxhmblEC/EuTcrSiUHdYsD/qxUvYn/THD
	 4bcXO+rjqTi5IFLs+YUMcNlPxyKjGawqvyLWshj1mZyRhPBSdJp5U9nGsgE5tbSE8sv1E
	 gyEPD2DDGE8YuNnvhsUdRd8bEU50NNbvQR01M62/X3jdn3DFOlgopQNapF3i4/CqTVxaD
	 KJS5WCYdid/bqEpedQ27Y+uobEpU20vPCT91wvW+TUvGGWfqR+HqG8ZYScd6h3u7PFjcL
	 fkVXZOoYlSsoWTFgPql3RZUWeBm0o5p1HgsV4QLI8nO5U35m6jtaf9vQB8Ao+zhogWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RDHD5GHf;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A565A606A32C
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 08:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A565A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RDHD5GHf
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso6496675f8f.1
        for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 00:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796285004; x=1796889804; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mDSnLYbme33YIR8ZYcaKfawWgilszP97sD8uGpqETnM=;
        b=RDHD5GHfzrH2JBc0Hq4Qvv2xtc5k5oSMlnYyn+s1Xyi5PCLtbsb+3fHsGUVV5x1wGa
         pxcC+edbEg3wni3DLuMlHp/roDhmZys71DP6Rmf9Hk4KdnRVoxm1ry82DP9vxvzLqX+i
         gUlsz5UvEUdWR6Dd+yYJRxre15Cpso3mKyKZVChW7zyjTVJhMnrJbB8Waf/SfVCN8di7
         4oAECsyd+/3nvZfEiOJTOHbuYV6ojP5Nd5pBsRWVPvy28RpUSTUFuE33gSe/ehTnMJKP
         ewEoLFcIMbX5s7I0VvqL4t+rQHrBF+bJqUKM/QB6SWu0SoPcX48KUGmitsKKvcYjgIBv
         UZgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285004; x=1796889804;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDSnLYbme33YIR8ZYcaKfawWgilszP97sD8uGpqETnM=;
        b=xrZZhDwnFEL8qb5HWZ9Y9ydrynOPYLbr+yL9cibQhS6UKGoYIXAIPQy5M2WC/hmF/I
         p4/hdMx6MzwGQtsNjR0ES4US8vnaJl5MMDOKzIL307oWjZtvIweL9+vaD7dn0NPK0+X8
         EE5bQSZ1bL5P5DwI6MhzBNXRoTnhKKLM4om3sgBXT5BBKawSOKyQyikXXmJBqyzEzSCj
         UJZNtg3z7J2OOxYG1RD/QGobTk7cdGrvf0qyjFsOmbDF3pc4k/R1Rs4jMTnrRB5VFbcQ
         r/JqIZasmxRTJss53nmJmCWY5Ni3Aq3pkicStEhGBU2wRMCGwW8EvROOlyV76cBOyqYr
         Nubw==
X-Forwarded-Encrypted: i=1; AL+hErGAj/N9i2GU8vrrvcNjz2aSowdarQI1vt9W+YxgLASODFsgxjkQjIRHrTU/MQKPYwlvFzdbydaxwpNeEdc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bKuWEyjJj9aQzYrqMn5l1TZDXVVGdYDoC1bRQcqZKeqOOVrKu
	zyPgRz8YlP4xa1lsG25fe4Y+XzZZ2kGy/tmTd60dRdYOsqymQbXWSVQfCKepLDC7k3fZhhXIEnt
	Y0hpUojwkuw==
X-Gm-Gg: AZFdTZeDqsiTbTUtmh3GYljTIUhCe/U5xy7nTX6BDZKzGsr6jw35n8iYUwOqX3vdZ3F
	mXv650AvB0l7KMTtW6RVrA6K9mb7jTWked3u3Y8zu+N7zTShM6uaEbyJ+LSJ6OUBQrHmNMaZs1b
	SNjI85mHK7C1zx/o1IPtEQsdtja5xehMjHJqd9lPT31LvEmL9fFQQ55SupQxSVrHM8nhVtd00Ho
	W0OOD5EPgJcWqU8I1YLEHOVrEABZRwfWMqeFELuH/GhRxmC4k/jUKDscHyaXZz5QLmiOGzTnZzY
	zFOahtzbamLWcRCZrUtZoO/gk8Pz0y/JjRLKOMmCwltVLvUxFnXZn7Va/Pi268gdLo+0YPUZGHs
	j8oCw7RDBk900F8XUQs2vVInlXM9m7vjDrkScBXTMBOp2AE2x4jkPk0yDOD4lS5oBTXkNBYRwLm
	zNMzqDwpUVtRarmZ71uUpVDRTrapzWxLBW8XG5wqiM8KCWnx5YIypnAObH4S+RlkE6JitTscNW1
	KylaXY8G3C5ElWn8Dbi5ESWtVZWj4dWQQHHLnQ4ujLQ/jSCIG6b0qGq0kGQZOf+clnw792z3xQS
	BB+1DL7c8LnvrWRU3w==
X-Received: by 2002:a05:6000:2283:b0:4af:e519:cccc with SMTP id ffacd0b85a97d-4b546663d5bmr64578812f8f.12.1796285003895;
        Thu, 03 Dec 2026 00:03:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm78904620f8f.56.2026.12.03.00.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:03:23 -0800 (PST)
Date: Thu, 3 Dec 2026 11:03:19 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Fabrice Derepas <fabrice.derepas@canonical.com>
Cc: Ignat Korchagin <ignat@linux.win>, David Howells <dhowells@redhat.com>,
	Lukas Wunner <lukas@wunner.de>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>, keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] crypto: asymmetric_keys - bound PE section ranges in
 pefile_parse_binary
Message-ID: <axEiRyMvpdd9fN9Z@stanley.mountain>
References: <CAOs+rJW1QymCXkr8-mU4kwMFvznnC98CXVvZMRjqpXwjJutdtA@mail.gmail.com>
 <20260815114533.2171445-1-fabrice.derepas@canonical.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260815114533.2171445-1-fabrice.derepas@canonical.com>

On Sat, Aug 15, 2026 at 01:45:30PM +0200, Fabrice Derepas wrote:
> Since we are now centralising section-table sanity in pefile_parse_binary(),
> the natural fix is to reject n_sections == 0 there as well, e.g. by folding
> it into the existing bound:
> 
> 	if (ctx->n_sections == 0 ||
> 	    ctx->n_sections > (ctx->header_size - cursor) / sizeof(*sec))
> 		return -ELIBBAD;
> 
> A PE with zero sections is malformed (a signed kernel/EFI image always has
> at least one), so rejecting it at parse is safe and closes the
> ZERO_SIZE_PTR write too. I will include that in v3 and cover it in the KUnit
> case.
> 
> Do you prefer it folded into this patch, or kept as a separate fix for the
> canon[0] write? Either way I will respin as v3 with the KUnit case once you
> let me know.
> 

It's been a few months...  What's the status on this?

regards,
dan carpenter
