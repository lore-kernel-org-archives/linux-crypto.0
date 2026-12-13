Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797123589;
	b=IuQxByGFBGPFMpdN1PvgqsfGlwfIEjMsxTHgTfzADOZfAUvYHeeXf2Q/YSt5lZjOs4Z+
	 G9LR2Ox/N6U0u0pOKFYcuo8brwRAvTIdTCakb8yeDe0JHfb/a6wgDOFnaqZmI5KzCt4v0
	 xccXHIxNEE7T5inGiGYXQW3WmzDXNW+bvPABSmktJhOfhPwurHXqsTbMXzBaqwFYdIXjT
	 eFJObmDbQcxubALI2txSxV6GWhk8lAnNYsNXFtyFiTtMuTgMnff4LD/WOncNthCmT6yWJ
	 3n0vbZrqpl1NwOoFh4/DmDD1+6UaBQrVGt1h4Mq/Y+tgQzwZ2GfRjwFRjRk0I4uD50w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HFBYDA8u5EJTBc3ljKspG8dJvYfSDgsDAq6JTQog0/I=;
	b=fkgUWtUCcaeg8hJi6SU+vbbSdRl21xlzRiNiA4b8I4St1hFTYXv2BA6fICU6Znobc885
	 ITD3g2QXzwp3CEYv2DrIdow2/vTeg0JCWJFAQVQoFSQVxcc4YjoNviETkK0Z+8XQCaF5y
	 ZcXGkwPYh4l0oZqQxcNmzPU+MXqPmod3WoDGrpY++U2y8DdpGPE643x67PQwNbqp8mMsa
	 Byny3n0uuEBMNAg2AWNMqa+ifiotsftPivIl2/JW3DnrhOhpVz21KTIyctYWZNzmSBJLz
	 uRsjmS6ucd3kn+Sjuh/OROnYnXkvF9BqgTIhvfIH6+NfHZtHKbN9bpBaMa3G9LuCPLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zx2c4.com;
	spf=pass smtp.mailfrom=zx2c4.com;
	dkim=pass header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20261015.g header.b=krCJUNgc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4031C606A31A
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 00:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4031C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20261015.g header.b=krCJUNgc
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5552e47aa3so280945066b.3
        for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 16:59:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797123586; cv=none;
        d=google.com; s=arc-20260327;
        b=V2Z7NgNw4w8X1TvaED9uumfCqcDPHQjbwB9r9MB70mOX1j4EWjwXO4N5fcZLhfRVdH
         5epwqyzBeTkECeFvPLj/IgNiEpTANMiux4BFSouhnpYOVu+EL2oZN0ggiHOyMKfWVsRR
         3eqCbLB0II5uaeMXAkcdwKRY2YjS7qwvWChKIBqJw6M/V+rH+NAXCf7BabYF94DucZsq
         AuzyLoITNfRnojGC+pIuJCewFwGm65JDPq9W9Vet6dGZEILpRNb/cN8brrXU+oE3epZw
         1GpKJNc3ORow7lsmbSot9y/um8kmp1o8FPCccPJSLOctbmjcTKlvFSX9Rnwk1+TF7TDk
         vSxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HFBYDA8u5EJTBc3ljKspG8dJvYfSDgsDAq6JTQog0/I=;
        fh=aLxhgAmCd/A1shxc0dSsfy+VA9RPQje2aokjuFS5XcQ=;
        b=mpJW32zFBjuVCJfzS+tqT4ZfrgcixYAKAusU0oieyEN3e70NTlVUHHANhQa4wb7/vm
         62mnNG7i1zNfc8Sa80KVVC+ZJaC6YLZQLSWWNQzakL+ZfmMujQK+fYvnEPjYdCrtkWnQ
         2lfNFpsPD/0yaZR4XcjqdN1NR+z04hKGJs3YzV+gHxnIxfVH9VgkvMnmSn7fJsjmKJmz
         aUxpYi/ZBGofJhtsuVvWvkuB3sYSZTj3n3QEUMIOV/jV94ee2MZYyxv+lEdrqpJ03E5o
         QqjoWXVruR84l/n43NflKmcUOdINaEMN7GtwGBaXAMn2rN9K+twZ0q5FAyPuao4QeE/8
         gGqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=zx2c4.com; s=20261015.g; t=1797123586; x=1797728386; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HFBYDA8u5EJTBc3ljKspG8dJvYfSDgsDAq6JTQog0/I=;
        b=krCJUNgcPVXnB+4ZHfAODdUBkqNbz+8nTKdAUsULS37TATt8JyPoOHUtcxPDcKSnIt
         n/zE3w+ZE9BX4/o4AD3oxfCu277+Tds4PnmlvdvrnQnomXzy/892mln8H+8bsvKzqnfN
         RWvGzER7NrnMC2Jv51eg8EXZA1lXNRn0mALsGvScucrBUe39U1QVmYbqi5sCaPyEfe1C
         kerHz1EZD6nZ52DS/zV/7qUhw2Ym0bvhAX/UlwDLj+M7opMhkbbFmlVXS54og/cwvIB7
         UEkmjgUNjrPBs+m/9MblMeJfKsI9XnF2m/EuSq5rS+PlwEIpUeMxJ0ju82DBYIXxDGOB
         YgQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123586; x=1797728386;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFBYDA8u5EJTBc3ljKspG8dJvYfSDgsDAq6JTQog0/I=;
        b=vSUS0LtFvyHlP+zn+/F7Fq/JQZslnFIY+bvWMTh2VO/AQ0D97rKI9ASvn9UWkdICgm
         eueYUPjoeDEmgu8M5ai/5jV0gZ8bCrKKAO+Mkhu2q89XvSzU+YWHydMgsDKRV2hFOgbj
         FQT+n/PeO0v95yUQQVP3G7rnwEy4RhgG0BwyWK7ORCX+CemQBLkB/9UiSRmFfrrSQ68o
         W+QEALifjVuMc+OHsvifI/ECYciafAU0GMuFacBCTZUgx0WHwq5TP7BKeyr1mFiSB1M0
         xMhPv+0sL07M/yCGvhXcl/bIGPcEXdjpW/D0pWMdRaPRq+Y7F1YbwAeo1vreIWkR8cM1
         1AGQ==
X-Forwarded-Encrypted: i=1; AL+hErH3VywWBup7uqfImegvNKvaXq9CZX94CqTT5UjlIcXHBXUthwHC0GE3oLOxc4UGIklLPqy+3+3xIGFxX/Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WSZ1i/m6bBADMcqbthXF1qq8SKW4oPsQKif8EDoOrBB+qejrJ
	5ePY9y4Two/PNJf9IEN70sopPJzSY9/+53oMjVImCpAFzxIjR2zAQOVmJ0YncuMUXCALSrL84IE
	WkDcALKmr2CyrKAKjawUG9VSJA6Lsd0XF/gX56geWU7U=
X-Gm-Gg: AZFdTZeVZ2SywDko1eRbkl8GaWarEbyOOnq7n2JXusmRwE6+vGcc4ZlgUpTZTp8x+hw
	XDcNlA8fNXxdR3bE0GgXB2R+bX7felNtxzFtwoSF4ghwmSOov1sz2sHwciMWTJ2E9VRoS9CgnpK
	gtcVN77VW0Wtr7942QFC0buMWOiS1v2Hrwh7lKEYgh6ZeXYynxJKt8Z49pwpnpeEwoV5YjWtuUt
	YRKkWBfcgg1dNpQWT/fgNVyeOZ4KJ9LJtYNJPtPrHjhXijoYvPlAJpEteZqDNU7tkz3jAK1+v0n
	2q2fy6zvqwBQRDLlG/pucwClhC9vLtIivBS1r0whQifYmL0z9Z3vbrVRWMHdRFWjq0lE+Twz/FE
	kVhag73fI/ajMsnHBZmWcWmAzjU/tb6fKq//oq0dN1yNbBi6RkZQchWa98/dTbKRULZ6jX2OZAW
	TBgrr5AaZhW1O+vo6OGDGY3vrKwbmDnsCdLXihyxkH2mIQXJm3UQ==
X-Received: by 2002:a17:907:d310:b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55edd72146mr143838066b.26.1797123585941; Sat, 12 Dec 2026
 16:59:45 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOuZWzyunL4L8zO0vd+ELBshg9fSEWx5ke6AAwWmc9JhzqZz4w@mail.gmail.com>
In-Reply-To: <CAOuZWzyunL4L8zO0vd+ELBshg9fSEWx5ke6AAwWmc9JhzqZz4w@mail.gmail.com>
From: "Jason A. Donenfeld" <jason@zx2c4.com>
Date: Sun, 13 Dec 2026 01:59:34 +0100
X-Gm-Features: Aa3M54qQ2tUURPSRVK59Go89YpNuPlZKQ5Ne4kwfpblXbtYuvEFr_kSJcjKh6fA
Message-ID: <CAHmME9qm7u26WBDoDd9UYDGi7auiwQsYmnhtRefT5mGXifWzDA@mail.gmail.com>
Subject: Re: [PATCH 0/5] ML-KEM and X-Wing support
To: Xiubo Li <xiubli@kernel.org>
Cc: Eric Biggers <ebiggers@kernel.org>, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, ceph-devel@vger.kernel.org, 
	Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Ryan Appel <ryan.appel.333@gmail.com>, Chris Leech <cleech@redhat.com>, 
	Ilya Dryomov <idryomov@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 12:54=E2=80=AFAM Xiubo Li <xiubli@kernel.org> wrote=
:
> - Groups: X25519, X-Wing

Based on the recent rumors, it seems like X25519 might not be the most
appealing thing to use in new designs.
