Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007830;
	b=Mm3ZQgPuPuT4N5wnEY8x+8CeT3UvoQeZlIrKi4I+E/c/nV78nXAifTg1wxPX1HrYjpak
	 WJqpHGRtN0C5zMIGf9i5P5CTzjIK1Ad6sAqoTUizi91LVPp/rveiDbInR7QKUJ4pSakuB
	 rnH464NXGhXJxzbgeXNiBIZJzma9ak/2yHfNc8Q1XpfHCQo+KOl8eyjMYkOU4F+WiOCAw
	 vN0VfT3ntmY8za5hV7ol3s7cqG3J6M+RBlLnZIlVARPAT31ebCSTdPg5Wea8KVrHg0SV7
	 tIcnLRKcTiCv67ivtjvmWij41ghM9nKQ3s9Mazpoh/TDWnLKHYIRU8UU8fQEknixpDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007830;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9SHiLQNCyPYpy6Vysjo3PVmgKn2gCg3BJOKhH3W79t8=;
	b=p/v5cM9TfwpVFZ4yzzQBLngtUXbNAliXRYRIThdc5F2CmDwteazkfd9LlCinv7ZGM1oz
	 Q8fglrqfW0lIXXWyQxo/CMr0EbhzBUZ8nyfj/m1WoJwjQSu5J1EWU1orlIUg5xcG7wp1+
	 VP2Rfv+/cXTSvN0Bqj3uGQ831eT3rcmgTRFcIWT39LatmfvyMicS3kAFt/h8RoVKgs2v3
	 4yfpz99ce5UKlsXkj2m6tSqPsvFXt74frb+DZY1QWC63jxDEp2vlCnw/nDfl8U7E9eHkp
	 RXA+DPbOaY/lRcOLzQh+RU8LqDBzSxiEVlZjza+m9zqinuWHP+NEm+x8F0IaC+75HdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=V85lzGXs;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972DD606A31A;
	Fri, 11 Dec 2026 16:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 972DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=V85lzGXs
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id DCDBE40E0225;
	Fri, 11 Dec 2026 16:50:26 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id UJpsWeRIrIYh; Fri, 11 Dec 2026 16:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797007823; bh=9SHiLQNCyPYpy6Vysjo3PVmgKn2gCg3BJOKhH3W79t8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=V85lzGXskyF9KH0KVj4A41FkTabQd+ceEO3P53oufz71FcGQH9yDOFEMZe+5HpKMx
	 oM5DNfPzvO50nMuMBdNB1UQxhKy03zhI9R+acRnoUW9sUJrUAIlagQEgkb8ipVy5Pu
	 Qq6dwLPsaw96g92HgD0QJNXmHR+ZJafN3GMxGasHM0iOecdT3mf+FRuSgsW4RKiiUN
	 dpkNm089KRQZnl62BOYP+qWTbCgjUuJhyuhlN+r6mkN2uNcr/2KpwiU8rekpHCd5zh
	 qAscS7PYSzZDiYCzABFkEu/bAhg1scJTrHklF7/2Cactmd8qflUD5Z8R0soQAHGvvo
	 qT1sV3O3GVG5KehM1HNM9jQfez4H+dUQLWwmnUPBoyuUmAy07cn3N+Nis74IFQK920
	 jmUGkAfJN0QFi35AKfncLambfxnEyyzK00W0lYAqIvcH8fvHGF5jHaSWlEGvH7a3wf
	 6nYByrN58rvwVC0hBF+Pqh7hYCEsfcVGXlAxXCZK06ztTEKmVfTkVKia1sKZNq8d8k
	 aqKm4U5kPAEzzNuzc6mFHWW7arANcGGHI+0sTOeGQvX29SvsbhK2loXJJgMY8D05Yu
	 Y6i9l2LGHN2BmxtN9wxfKfuABMsJQWZ7D5pxdVmCRYZBlfd/LmhcOSsp4k/fPr9Tse
	 gP14btiFkC51o+Ia/8gaAKBI=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 1005240E00B8;
	Fri, 11 Dec 2026 16:50:00 +0000 (UTC)
Date: Fri, 11 Dec 2026 08:49:57 -0800
From: Borislav Petkov <bp@alien8.de>
To: Saurabh Singh Sengar <ssengar@linux.microsoft.com>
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
Message-ID: <20261211164957.GBaxwptedLXLOImul5@fat_crate.local>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210205228.GCaxsRDNMBTiH0nrga@fat_crate.local>
 <20261210230426.GB1957487@google.com>
 <20261210232437.GDaxs0teJz2rz796Yc@fat_crate.local>
 <axt+nTj2GWI49arU@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
 <20261211063227.GFaxuY-0d3nbJ5VO5r@fat_crate.local>
 <axufexjNo4l7F8Hh@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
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
In-Reply-To: <axufexjNo4l7F8Hh@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>

On Thu, Dec 10, 2026 at 11:00:11PM -0800, Saurabh Singh Sengar wrote:
> The use case is reducing boot, kexec and reboot time for large cloud
> VMs running a standard distro kernel config.

Ok, I guess...

So we need to balance it properly, Ard mentioned the diminished returns thing
in the other subthread and yes, I fully agree.

Looking at his PoC:

https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git/commit/?h=x86-crypto-alternatives&id=f33716d176cff6a3acbdf2f74e6de14960fa07f6

that's a "hell no" from me, from a maintenance POV. Especially if this gives
some meager msecs boot speedup which is only in some cases and not even
ubiquitous.

So this needs to be designed properly and in a sane way. I don't have a clear
idea right now but I can imagine something like crypto can know alternatives
patching has run - alternatives_patched - and then act accordingly and detect
features then and prepare static keys or ... I won't be opposed to even having
a synthetic X86_FEATURE flag for the really low hanging fruits and where it
really makes sense not only for some big fat guests but for Linux in general.

But it needs to be designed properly and work naturally with the current
design. Not be bolted on just because we can.

I sincerely hope that makes sense.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
