Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799139;
	b=V8+RJxlbphWwG7kecFOxvbyz4hfc3cIUd7hVuhaVghMAquVzXjKM19uwRExDmPa41USy
	 RHCLgCjKzwnqYGdZ4gMov8MH68FoCOIro51aW09mgLPQxLM2pduFBGDp+2xSgXMZYXMB5
	 Vu6dQ6y6bsVNccwGewWuOXzGkb3ao21zi+KCVgm0Y5WDCCQ7BkHxptbtp/0lOFgopNFrP
	 /qVEUDWG2AixGPlWGhDoTb3RhIH/q+0Am4c/mluBkNX9pgGLpyco+rpzEUrF7yNCOYRYo
	 +oe/u7DXSiVHGCKvNdN19DhueLns6/SWxmmDidzSfzWfkoKYdbh4r1H/CAK+SQAXxHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=74Fnn/EV/OkL4w3CxeXp8oG4wxeo/8i4yz0xwSMQFT4=;
	b=Gmb/e5Q7FTgYzm8/Z1llwpTSQG2beypQH3JggwpD7LJEv7VWc3GeWbQu/H0BcRNOZhYx
	 6YON571Jn2IZV9jEaA/vh58IhTQq4KOY7ls7EaW2k35NuhlBw9EOhv87kRDe6+HLsbUov
	 YEOtRvoA2FBket2czqdwZlIdEh0BcawXSuDRPpUDAy5FgHJyJ7FwBtPDT8BGNzlQM333Z
	 qN8UV3i8k8DyqA/5o00VxyhAspd56Q7lMjgt089+eLeNzQLsLwV1wxotJ6x4WwdqQ1LFF
	 ZTSPhb2nzs5/9TSXkL8f/j6sdLGz5ob/SKYPiXr6PrHFPTKldYxOpVN1Rhr4n/lFizw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fK+nrV+2;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8D5606A31D
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 06:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC8D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fK+nrV+2
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1128079eec.0
        for <linux-crypto@vger.kernel.org>; Tue, 08 Dec 2026 22:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796799138; x=1797403938; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=74Fnn/EV/OkL4w3CxeXp8oG4wxeo/8i4yz0xwSMQFT4=;
        b=fK+nrV+25Uf6mhQSzCYPoucfHD4z+1XRGcZf/e+hnoPPRkqC1i6AqPB+1eg/Mxzyju
         eWv/qmC2JqI7v2P/UARLxzZNl9jOHRwxVKb1FezwDxZ5FnuZ/soc76RGaJ1/CAJPPEYH
         WOKFGagFselwCCJA6OXYCGg4XKx3rjSoffDVGpKGTqRYxc4kWEUc2xbfLT0dfMS4wckh
         h+Nox7T2gzvqHgeIT6Awlge6UxMFSnxk792x9z9WN3abo60eGAOfE4cJ7I8J2dEMQS4C
         ts4EC90hnRkkGtp2ZNh3np5XHAoOI6kbkn8wHlSclkd5Ka4M5iFHRuG41OA9jIjlwV4D
         dYYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799138; x=1797403938;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=74Fnn/EV/OkL4w3CxeXp8oG4wxeo/8i4yz0xwSMQFT4=;
        b=TUNT+FJmOK4NIPUza3lTqnsof/UGdti530kFgnp5KY6KSc5vMFmIPrffR+3zlTiY9g
         GnjkoKuXcadSMQjcdUy2NaVmHSBMxULT5eXkp/W7No24Nz1+Srsip+efDV/37qFkbQHG
         zeoiI39ASb03eIYiH3/0llg72Glvnm1d/Hs/0MnTa8uRoDKyk014IAQgDDXhZdX1zNLS
         RTTKn7q3DDqnzFiYdvKy92GZVgEIt4CjNdF6rY93ysyyFEZ01c7zjlVRBjq+dMOM4ItZ
         wLnSBUhOSXZyHF3/Oj45yWC7tGxuIYnizX+0VE1dz0mojh3zKNmeRxQw1LCNOzBxOgYb
         F8Lg==
X-Forwarded-Encrypted: i=1; AL+hErHibYxxYWL5TiExeWDud6Pv+4f9xm0qqv1k7GlNUZJ+YuBKF78AmfQ9L3YB1G15TR3FyKTR6dzHvcNKfg4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8S/jRyO4flXJ+YCkc7SwOWq2eazplaMTBz+R9W2rXvZB3hZA2
	caLNxjStbaZ47E6IQ9yvXcAzj8Lkns0lpAAUG6tp5rqpFYjOepic74Utfnfkyg==
X-Gm-Gg: AZFdTZdnaMWEw27Tu5e18fWIbulWwGM5x0qTTNjPvBND1Xw50sBMm8itcC5HAx1F9C1
	juih/dCLkmePFrt9GCzQwNs2Yo+ppMQ78wW7kZGJSdaBNpkzsyvXZEuMbZdr+2DU8PBy0jW/hTz
	XSzkCLTjEkUnmMb9eyFPfRey0gX552KnQIagJA2JCqGWbDXtuHxgkTS0YDo8lI7iXl0XM9LBeKw
	HxHh4DdJcocHh6MsbKDkzxCw1mt+g1FzHuIATYMp3GzgH00Z5I3a55f5PQtxhcTbLrSUwwgCsZo
	81EpjBKbIUBH37mPhduxXDAhnB5CAnl7M8EDUj5u9AWMZs78IzFLfyyEAGapCQ+0ahnrlkNoe+M
	RyrKOD0ApYZO9pHIoLIyCj6KsxZiYvXjaUQByXC5TCizdzdHH918izviYrqU9EySFXS8lmxGMmL
	b/N8htjemVTthwO7jtcGY4Idt5QGZapVKWboYA8/vjGnSSlvm2hG3X6bjrBDAVquyuvfYBpr09t
	x5Et9+LxJt8zvA3n2B4zG4lQsZFHH0tKqPGDDKCJobzLHbUE0VgGHDGJm6Z4oScwCKDFvcxB5ax
	/fkahBOLPJAJZn3URLZ9sEHbsTn9tDU5AQosUcdlTA==
X-Received: by 2002:a05:7301:da86:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-389bc5e784dmr1712954eec.38.1796799137789;
        Tue, 08 Dec 2026 22:52:17 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm5100789eec.7.2026.12.08.22.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:52:17 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Ashish Kalra <ashish.kalra@amd.com>,
	Atish Patra <atishp@meta.com>,
	David Rientjes <rientjes@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jacky Li <jackyli@google.com>,
	John Allen <john.allen@amd.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Sean Christopherson <seanjc@google.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Tom Lendacky <tom.lendacky@amd.com>
Subject: Re: [PATCH v2] crypto: ccp - Do not hand a short INIT_EX file to the firmware
Date: Wed, 09 Dec 2026 12:19:23 +0530
Message-ID: <20261209064923.149316@gmail.com>
In-Reply-To: <CAJxe5cuYaUJFBOmvC72TSK9Nc10Jh=b2s9TO9sto0VVXrvu+1Q@mail.gmail.com>
References: <20261201052947.2306233-1-gokul02k@gmail.com> <CAJxe5cuYaUJFBOmvC72TSK9Nc10Jh=b2s9TO9sto0VVXrvu+1Q@mail.gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: reply.sh

On Tue, Dec 01, 2026 at 01:20:41PM -0800, Jacky Li wrote:
> A truncated file is expected to fail the PSP's integrity check, the
> retry path re-initializes the NV state, and
> sev_write_init_ex_file_if_required() overrides the file.  A zeroed
> buffer takes the exact same retry path, so I don't think the current
> behavior violates the documented contract.

Agreed. I had missed that the SECURE_DATA_INVALID retry in
__sev_platform_init_locked() is what handles an invalid buffer, so the
changelog was wrong to call the current behavior a violation, and wrong
to call the buffer the platform's saved state.

> this feels more like hardening than a fix, so I'd lean towards dropping
> the Fixes: tag.

Yes. v3 drops Fixes:, Reported-by: and Closes: (keeping a Link: to
Sean's report), and describes the change as hardening on top of the
design in d8da2da21fdb. The code is unchanged. I'll send it shortly.

