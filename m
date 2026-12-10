Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935980;
	b=kTyTOAQOX5p6rK5sW0eCVhrFTE49J9QVDb4KK8AUNt26tgTgNlAmrpfBWbId0Ifh2ict
	 hUI07xORGmo52mCf7i1FKqvltXdv2LnyeUtVfCVJCyDW8H9Lh6nDcO0vG7dkKeLOnp4h2
	 1J8anCDDFcqaS59cirIYP86IHCJGPDcjmG67gGU95y9iQJ28/Yatdel4MlsiCvb7ezaOB
	 IhiDOvak64rr2UOSGRgw0n/b7O/oHP4EjRlkN6HznH7Ty2N8cdPS2vxIUaCpwXACxcEY2
	 vJhvIXhdju+0gT8Bxw0kfJ5y9MLA9MrtKxwJFlp21b4zR65NhZsEPQrUnOP9hDHUpxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935980;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ErWvb3/VCrBSrQXEIdnBkadzV0wB43wp+APy4wK0QOo=;
	b=s2PploVJ5ocXoLCBzVnJyHIySLgPkQutP8zFBJ/KfA1Mj0Sv85+/WtzABJx8DasCuf7+
	 DBMmFqQ/YOHvrG1ruDI0G3CNM+l+mYRwvKaD4+PkYSF/zBhyeNxmooWaQGeaQbZDVR2cC
	 PqBWps4s6IhtYYaQyfv+7pXGfVaCd4U2nqmjUjLHv9eQJbmxjoTDZETYSr5Tj8Tnqp31J
	 4OObbKe4xWYbf3qfbHO+K7/Nh/PUBnKufWavfqslUXiO78ZnCp8Z/TIJZ+uerhu6+dfix
	 Hperrm3KGIflM0FH16VzSmhdp46xS5GBDYq8rIAmKsVEb0qV53hYRzYhAZw5fnrBrEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=WUQL+VLQ;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44034606A31A;
	Thu, 10 Dec 2026 20:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44034606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=WUQL+VLQ
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id CBB5240E01D2;
	Thu, 10 Dec 2026 20:52:57 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id FAMSqmWZU2tO; Thu, 10 Dec 2026 20:52:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796935974; bh=ErWvb3/VCrBSrQXEIdnBkadzV0wB43wp+APy4wK0QOo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WUQL+VLQN8fT8zOt8I3w5YvpxlZ7TFA8V4B7L+deuYQClhq5uUfVsTYW+n9k6g+Ve
	 SWtLQ9GrGtwgvhkuJgFYfJA1bKpes5nDefvjktcQ/6D9RNwsurogojXaObKJd99L8C
	 K4T8gQCKgBeRhGkP8NjI9YMoeyrqXzvqhmB7XJGR0tA4Xu5IUlZeQayaTlA7JgrfaT
	 ywaa3X//jbm071yI955+ff+HIPmCafd3GMGKydsVdUmVgQEx+MM0ENKyy76gm+BiPI
	 TFgkaPTlm6fvtKkV8D7wc6Fd14xA8M4BooSIFWt9t5vPey2RrnwLi0X5PktWbOAcyK
	 o5U9f55KlGFFosbjEjUADxtr9A0nohsbL7AME8Xmi0UYPKrB1lzEbMoPTN4b8xBZR1
	 RCkDDwYFqzaKt+jJoGlkq4Lit+hy5H+hZU96I6/Dmb3N4PjZkdCKBh8u5gYwqjqjRv
	 i2wS0B9UEG2gNevNTvellTvIBkY/67ei6q0x18KpfI90f+3UoclQF2KkinClZYZGWb
	 O9eI54YJxUtCFe61LWohXERsvYQsWWntVtLIdm0e7Tl3EDPM1uaojQfsHT628RTK74
	 Aig1rsIvsTxH/pPPkSDvAr/3PmB2TTEYTu2ZnK4CVJGrWEY5oIAwf+s6Z/pL1hCwkQ
	 +fRFTQif9hNBm8k9MNfhLzRg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id D232940E0222;
	Thu, 10 Dec 2026 20:52:31 +0000 (UTC)
Date: Thu, 10 Dec 2026 12:52:28 -0800
From: Borislav Petkov <bp@alien8.de>
To: Saurabh Sengar <ssengar@linux.microsoft.com>
Cc: Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	linux-crypto@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>, linux-modules@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>, linux-kernel@vger.kernel.org,
	ssengar@microsoft.com, srivatsa@csail.mit.edu,
	jloeser@linux.microsoft.com
Subject: Re: [RFC PATCH] lib/crypto, lib/crc: Select optimized code before
 SMP bringup on x86
Message-ID: <20261210205228.GCaxsRDNMBTiH0nrga@fat_crate.local>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210163806.1246348-2-ssengar@linux.microsoft.com>

On Thu, Dec 10, 2026 at 08:38:07AM -0800, Saurabh Sengar wrote:
> With this change the library initcalls take less than 2ms, and all
> initcalls are done 263ms earlier.

So let's hack in a weird cpu_feature initcall which probably doesn't even make
any sense outside of x86 just to shave off some msecs for our use case. This
looks like a patch you should keep in your trees.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
