Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018875;
	b=wj/tRlF4M1mvN61N0cSrGTs0S+4k9+sUUyPv9cgwbYkhKrEUz1uDJYy6TLWxrimroWPA
	 8cH+Ps7J4+dxn8ENr3KgPbVvZZL61yKaKi4oHo17wA6paYKtKEnsYUE5y6n0sHoFiDRkL
	 9Y/g/FAeba4RUkcKg/BmZUkVI0ln0KTckFJ7DeWGOQvO/IO55IkPO5p/laDaRdipr+ujC
	 mzfmRjxyQV2VWLaQkKAAy0vej5NfDDgsr4BPmjCBYeigMsGkOW8G4L+JVV2eEI5VhEo2y
	 0iXABlQw3+6dvVTLWSADSZUyVcl3cWUq3bsSe1uZPqs+pW+s4QKcs+EsO6ZppDvDGLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
	b=26q3+19KmaoZRW+SwkS56+ymHxwJ6bpIahPJ2URFKwE8MP9nUPH44JU0l/MBECCuL6Ps
	 6Nzvx0Cyk7Pu+1DlyVTGRWWF4QPSOjMi+YRTDCTOEJgRSZUbWxMFVjpJLIe4UJD7PQ8+S
	 wPvx0UR58CN4gOZ4PkAucshDz2sCNIo477OXyeW9alSxyDNFJ8alQFYYo1oWrLUuMNtlC
	 zhNWGcd3J1ok+m4CnDDmY3jL5jEYIPbcL7IaI4rG+jjPU9rXIbUVIvOON4vfK0qHu6ZzG
	 KhUDGzOo/z7u9VtrS0WB1K1dmSjJvlhChervdnkgxvKzGEzgwpaGz5ZVCONUy7lwg2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=XR9zi6Nf;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7469D606A327
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 19:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7469D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=XR9zi6Nf
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55db674106fso8685761cf.1
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 11:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797018873; x=1797623673; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
        b=XR9zi6NfJHVIecluG18qq09B7rXByJvwwODD1qgJOj6k0/lU17XPLo0v7oeZqJjYK/
         2QQDBTccRR5VCjVyS8SpLJC6L55vyyDCCXFfrld4FyKzlgAgwRbAeugu6y6wy77/Sf+K
         dFZ3q7qfj626dnIW2itEf5x47XUebyCt6O/IuG9RNZPUgTi2YYzeim+Wyj5mStH0/pzG
         MM46fOiFuS3iFg7ZacYC5yLYrbNt6pvO4PlKmh8/4JWd13iy3J+LR7JXAcRLvLqVY9dZ
         waKZc4z+N/gi6RLRSLMx9l2P9IAyyUZ7m4zVNxSDvo+G3MxWcmASdqA+Jq1o9taPEGiI
         1Ohg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018873; x=1797623673;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
        b=LCEZoJMjzTjZTSOP3twuF55rXFg/oYSJG34F35bpTz0odvf4z2k2hMjCOVL+CHEE9u
         SpKayg0Tur5sqXnTZR7FByNaeUOmhunQ8ATBvqovrU7gfC5KVHmz7y5f/DhPGiBg+DC0
         ncLamzWeTrxDLX/XfVVVi7lEm8HnbtA5ksyiXTBJKKXfO3k7Lxudgz7/VfL33WryI+p4
         U8ZTV+iYQwJOus+iBywCsTFOSFfPDC3AD4EpOwCJcEqHaJf2DjaLwtuGdUdfs0s1AZK+
         pNJBthzmX7o8+EtAYKaBKl3F/APefPvpv2MFy/Rjz1gq9W8eDiMH0TeQiJ1jD7yMam2s
         RcWw==
X-Forwarded-Encrypted: i=1; AL+hErGmFkNpGLUlu7mlG/LRkZcT9f8VgCCV3GKaMqVosX0OeIekfFgBGjAzmydr2cMIKZ3/Lnkw6d/OFKXtbhs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BfPmLpUWz+3bxqcb5MqOWOOaGJ9WuYUONmvjSFTygZlIxSyh4
	PUlaB8IK40Njo+RG591QfInlHmh0LliRWdrtU7R0gaoAMRVa9IMOAS6qJXGBOBJNAhI=
X-Gm-Gg: AZFdTZfwuhKPFswvpNygq7O6yskNWizwDKEKI785JAf3g0x2GkSNE7J7XXUiA/UC4h9
	2XN/RgS3Zzh168QfjgezPNZ4J7M91dOYqhel17HQIirabcNz5QnIcS0mbytVQ6buOC8ymA01Cpp
	+oUDF7sFsqUWrE/NG5hkXViJ0hXtPyNvqidwocAy/+dPkY852SD1SP3PcIThcsxNb2vC7xCJWcP
	kICqNvtJ4+Oc8x6yAKOyS78dxwJj70Lw2tS/ZG/U/3ICOZf6OwilFp5DZiCC+p0dMdKdM2z56hO
	LMgTVhfcWOrB3xei5QaFm7hdodTrwFjEnBa+a+RA/oG/TvhbEhCBFJiNLb8Tp4Nia2JEkJ/yLWt
	Wkpx7WRqajpQlf+GVE5e7/Hz+Umg4FPDM7qRT8PMY1I9+APTMGPJ5k1CqE7TpS9nzD8GhW9N1Am
	hTryb/gITKkQKo1UgGJGtGRCjtmqGYNd+QIxewRvnDIKUXK78MQdmZYoWBQRjxCnX5lbXB3DhzV
	Dq4Yyc7sthf4xkekqrUsb1CA4nSfdcBa2bLVAm1YFcxPV8GyUppI8Pu7zr6ZhY0GCm4I88RWc+P
	TmC84JofyVthX5J+XY/xKcEsvmpgWOM3eHbPfspDwxT7VChHgL9AwjEGZEYspc7JFQPiVymIwWV
	+0W3EdQTgL2V9Phs7ZLQbUytKEhaY0c87+uRSu1nAPOiJH+HWgj5m
X-Received: by 2002:a05:622a:1ba6:b0:536:5880:18d4 with SMTP id d75a77b69052e-55ea6ccfee4mr3287051cf.11.1797018873324;
        Fri, 11 Dec 2026 11:54:33 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a7b0f54sm24257561cf.28.2026.12.11.11.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:54:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc6hM-0000000DWxQ-0byW;
	Fri, 11 Dec 2026 15:54:32 -0400
Date: Fri, 11 Dec 2026 15:54:32 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Lukas Wunner <lukas@wunner.de>, Jiri Pirko <jiri@resnulli.us>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>,
	"Steven Rostedt (VMware)" <rostedt@goodmis.org>,
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Tycho Andersen (AMD)" <tycho@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Michael Roth <michael.roth@amd.com>,
	Liam Merwick <liam.merwick@oracle.com>,
	Pavan Kumar Paluri <papaluri@amd.com>,
	Joerg Roedel <jroedel@suse.de>,
	"Pratik R. Sampat" <prsampat@amd.com>, linux-coco@lists.linux.dev,
	Santosh Shukla <santosh.shukla@amd.com>,
	Scott Soule Cheloha <scott.cheloha@amd.com>,
	Ackerley Tng <ackerleytng@google.com>,
	Fuad Tabba <tabba@google.com>, Xu Yilun <yilun.xu@linux.intel.com>,
	aik@ozlabs.ru
Subject: Re: [PATCH kernel 1/4] crypto/ccp/tio: Keep the SEV-TIO host state
 in the TSM device driver data
Message-ID: <20261211195432.GH2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-2-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-2-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:10PM +1100, Alexey Kardashevskiy wrote:
> @@ -369,6 +391,13 @@ void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
>  
>  	memcpy(t, tio_status_page, sizeof(*t));
>  
> +	/*
> +	 * tsm_register() creates and exposes the TSM device, so it is not possible to have
> +	 * the driver data set before the device is visible. Until it is set, dsm_probe()
> +	 * refuses to connect devices.
> +	 */
> +	dev_set_drvdata(&tsmdev->dev, host);

That's because this is an anti-pattern for building a subsystem :\

The driver should own the memory that encloses the subsystems struct,
and everything should have a container_of relationship so this doesn't
end in troubles like this where the lifetimes don't make sense.

It is probably easier to fix that after this patch but <SIGH>

Jason
