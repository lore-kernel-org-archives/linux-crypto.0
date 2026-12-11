Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981781;
	b=HcPY8RQIFA2ze0PtHlWFEETQMNo0e4ImZyH6lvaZ2OygHZ0o8PomXDlE+qGOp/uWGTcn
	 YBfhT2wbdvaf/sDRMvqlPKidwEEHpvjMiD4xYCIfvCpdN8nM4FrkUCOj4fN24ZIPvIQ8I
	 fEIBmQyYgRG0ei+vbltTcIapggZ1oESwbfhds86u9dF3ui/Cdcd2uD2+Nj3mLtW850Lu7
	 Pjw4o/4X+OoHbWDt8gARV5oRZYz+oynTbXy0oc9neIfAkGW7s5WtT6Mec5t6wPhidDspm
	 /VjaIwdAjaLO5kvhFuemsOrvdnjAEETIBGGcUYmo/YzpKEGws8Dp7y5RmJt/xfM4r/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981781;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=QxcLfXTtfsFvsYB2YY3T86bjMj24ZziHjkQg8XRPPEs=;
	b=g6IhR9ciNcWAZWMkr5MWfr34IyqD2ztxizwg1qabpotVgjS0LVYj3DxKVXN8NgBbyRr3
	 aEVfn9WTy7ZdVextAII9OJwn8+sioFAT4BnQcy/t3fF+zhRnaF3y4AnhvfCGG+NA/eE6s
	 TDS3uVoR70flXlmo4Z43Ri51+9jguevfhZFeB2SQm3TN0sH5SbQViu00ny7/xLVoV537J
	 6fqGv3kiskOxE9HmehTLqST1i2mb7odRBLQ+XZ0o5O4jhPZbXYvdDRZtstvitzfE6UpHn
	 /foRmgfMptSf4sTg1mx6OGKHZJMThP2MvPo2dT+yXwH9m/RuGYdxnadMhPsgJ4vGvfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErjDatFn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9AB606A329;
	Fri, 11 Dec 2026 09:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErjDatFn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0841F0093B;
	Fri, 11 Dec 2026 09:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981781;
	bh=QxcLfXTtfsFvsYB2YY3T86bjMj24ZziHjkQg8XRPPEs=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ErjDatFnXb217wnHXf6pXxz1dHyB3m5rhZDEunenLuN7t/e5GXMzq3fyBaQUM8dJ3
	 DWTBcfNzKNt4vzJJC3p/ZtAagAEjKPxr5mRddjIQdEjNVA8JBU7J5VOSlLV8Y/m2PR
	 Vail5tXTMh+7jan7hmipiJNN2X2FAsRjg2Y9h6+V0lPNEkMGA4VX+w3heCxNJqVofk
	 LweeNK62Z9QldMkp4vIWF3qTo3NAlooRjNDlmX2+KpUgEY5yejimeLggMchI4caw99
	 zVJJFBgxfk0ueApebM9966AVGxR1bgK96+KalhXsy974wvhHf0i0DRygE49Jcqiarn
	 P0GlPBoxlVSJA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id D3A7E198003A;
	Fri, 11 Dec 2026 04:36:17 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 04:36:17 -0500
X-ME-Sender: <xms:DcQba_Eg0psvMCIn6lqXgHkwO7Odr1LvaRgPLtYW6stcSOz0kZXdyQ>
    <xme:DcQba8xC3o9wReNL7oCqPn-G4NpOh2dkTcd6myDLsHpOGd15zIIBMaArH4BjaGD0s
    66HOJJEHyKUjGRSLKNBInsDcSc9O547f2NPjgxftE5jthJWKWDTU6M>
X-ME-Proxy-Cause: dmFkZTEO9cEMvUIwl8eLkS8aSYydA8rAWaKKl/e9KnPjXot95fSIBpJC6dX3+43pKvR4uI
    Dsh2EOatZfnLXpSS28eZDC1cJtybEAdqp3ZlMjQrc4s+VYe6CghhIiZYZfUhvZjatIS9if
    Qr6Quz4RTBWlu7YjW/61N3ua3flJjSHucP6dpSQbphfdXfnxIssIiBN5GHSqCNnWz0HTCq
    Sk1yMG2f1rNOvTxioQTxUv1Dsi73ryrYgb4MN9OwgRmOuEl902chLOK5ZvRc2v3CPposEP
    MysFweE4kidpvoqkj0wKSel+BLYSaBdY2Q9pUO8Gshm3fFEzSu87ksmeoVX1rrtAzTunLq
    HCfUlyHOxIEaybrKcDYpPTqL2FUdoLumUHx/C4HTm6nicDl1B6wQENijuim3ZlnbQ5bWxv
    S1r7k1lrdo3aX7Uva2Mb+onwP6CaxX1xWYLauSb7fGSgZop9MJdJqyq0zKN3NfjXRg/qZR
    JNtZ1plK842al1nBwo9+1v/CiXMZSiiYDVrdcPa9iQfnSLXKdkknFT3L6GR7Q9PJ2lEr82
    klFO7P+AY/DMQdjLsGwj4O1g10DgLMjkvGJA7aAIYZNIfIzGi04CFWzhGixGFlQjC2Mw/h
    S9oEgkhblOxUlC0R23p+tT7jji6NqM6rkVQfsP/8Y8ou+dVOJVXV+ksi7vJA
X-ME-Proxy: <xmx:EcQbawBk1Q46m7Z2nkdCpddoWwM0OASXqmSaYCoAxBwFXSHHhu3Okg>
    <xmx:EcQbawBEg2i9kSyoJsB3x7uqbGGgNnaLwc4a6iF35v0QMQkNtSTlTw>
    <xmx:EcQba_oJcSli9iHYy3XmPIM3E0G2CJh3y58pcH8l7zEFodwGomnMkA>
    <xmx:EcQba0DDANER64gQ3plhhCa14OGeLtguu8b1bFKQdytziC27UFFCGw>
    <xmx:EcQba3wjmMdjZEEySqVjjEJVlYAWl8kTETMYVQcsEitFku0PcIapAuKE>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EF6CFF80093; Fri, 11 Dec 2026 04:36:13 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:35:53 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Saurabh Singh Sengar" <ssengar@linux.microsoft.com>,
 "Borislav Petkov" <bp@alien8.de>
Cc: "Eric Biggers" <ebiggers@kernel.org>,
 "Jason A . Donenfeld" <Jason@zx2c4.com>, linux-crypto@vger.kernel.org,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H . Peter Anvin" <hpa@zytor.com>, "Luis Chamberlain" <mcgrof@kernel.org>,
 "Petr Pavlu" <petr.pavlu@suse.com>, "Daniel Gomez" <da.gomez@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "Aaron Tomlin" <atomlin@atomlin.com>, linux-modules@vger.kernel.org,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Mark Rutland" <mark.rutland@arm.com>, linux-kernel@vger.kernel.org,
 ssengar@microsoft.com, srivatsa@csail.mit.edu, jloeser@linux.microsoft.com
Message-Id: <029aeef2-a7dc-4d6b-933b-59d4ec271a89@app.fastmail.com>
In-Reply-To: 
 <axt+nTj2GWI49arU@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210205228.GCaxsRDNMBTiH0nrga@fat_crate.local>
 <20261210230426.GB1957487@google.com>
 <20261210232437.GDaxs0teJz2rz796Yc@fat_crate.local>
 <axt+nTj2GWI49arU@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Subject: Re: [RFC PATCH] lib/crypto, lib/crc: Select optimized code before SMP bringup
 on x86
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026, at 05:39, Saurabh Singh Sengar wrote:
> On Thu, Dec 10, 2026 at 03:24:37PM -0800, Borislav Petkov wrote:
>> On Thu, Dec 10, 2026 at 11:04:26PM +0000, Eric Biggers wrote:
>> > Speeding up boot is valuable, even if it's only by a little bit (and
>> > mainly affecting systems with huge number of CPUs).
>> 
>> I don't mind at all when one is speeding up the boot, as long as it is not
>> a hack.
>> 
>> -- 
>> Regards/Gruss,
>>     Boris.
>> 
>> https://people.kernel.org/tglx/notes-about-netiquette
>
>
> Thanks everyone for the feedback. I'll drop this approach.
>
> Ard, if you post your cpu_features_enabled() work, or convert the
> x86 glue along those lines, I'm happy to test it on a 640-vCPU
> Hyper-V guest and report the boot time impact.
>

I pushed the PoC branch here:
https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git/commit/?h=x86-crypto-alternatives
