Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994294;
	b=P4TpqwcXL106kq/1fFufHOpo+nLzkNhTbnNqD4Oc/zzPf4ovwyMC6GmnMRQS2W8rXG+J
	 CQYIWYWmUOC7hyspJ87Uh2kR/WwgJN0zqJj/iygIECHi0ezDZc0kD+fRhYeM0U7NtqLd7
	 1cfsrY0yJj6vvqBsv8UWGyiECsb8n/MXlw4p3SdCoUQo+5LjizztO249muMElXDlj2QhB
	 7/MlRkWbiS+e6+bg/ZvFIhBF5wpL5VUxUBvouA5ab/q3u+T2FCYE+tE0fqArCDJfZfFQx
	 1ZH1AX+lm0vc7cUt4JD3q1mpoXackH6/yBdPKl1mtGqiiUqc16oCgiCdRlKBhLvcS3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994294;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=t3cz7lSs82oGsMpHA4+aPz1tK4ZRqAnFUoqePNJXIgw=;
	b=o4IQ9qzUFrDrhhaJ9R0H8LORWQae8Thm/f4ija1Cgmz55sU/P93AylH1EeU82xv5YCmo
	 q3PsOtTr5HivDge2VrqrMacSy4hFbwsiaMTaR2tk2hQO9P9K0txUWAbcm+QW4qQmB7Uqq
	 H09XJccQIKBd+vgfusj0FMa2pRRy0z8X5DuonX5Okd14sWXP/NQV/5Pd07GyaN3PzCJmR
	 /OttRaaZH/n21MsUk+cU60lv/1sencevZz75ThGxXJX5StWz+roomhCkV6jEWhLWx0iPL
	 SD0z0XQZgvbuT5MORYn+JCqeXKDQYF74XMVHMBIzbSRcWygU5e41iFrOb9N6aanEPdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQ9vXO68;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14F5606A31D;
	Fri, 11 Dec 2026 13:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQ9vXO68
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDCE61F00A06;
	Fri, 11 Dec 2026 13:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994294;
	bh=t3cz7lSs82oGsMpHA4+aPz1tK4ZRqAnFUoqePNJXIgw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=UQ9vXO682jxEGBMZQU5dOF4zv9LswoSdygPFF6oQ5fjRpVUa/8/N2tIWqgARz7mZD
	 /h2ejY7ILjYlIg84EdHlrU3UBYfGLD3bujvHFyLXK8XD4hEn/NBzS3916jq19e3CAo
	 q+DlYX9kO18TT0K5ekXc2NQGqJaW/TYVSXbU9RQKFC47XFRWdrg8PFNGQ+/Dynew22
	 N/VufvBzEOgWqV8T8tO5fnbZeim44AWbNfKadkae50y2QTYghc5rzlB4OLs9wVeLn6
	 xGiiSaehdiQ55PfxZ//W5a+p7xy+CLtYXyHF0SQpA2JfGDRU+OBnKd67ZFb0uuUO8M
	 /M2oDaHuf/20A==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 05AE1198004A;
	Fri, 11 Dec 2026 08:04:51 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 08:04:51 -0500
X-ME-Sender: <xms:7_Qba4G4XDw8Vz4cDwUCtZxqE8vqoLQ27bBBfLS37oQUTJDGBtH3gA>
    <xme:7_Qba8JIudGTpi1ZQuLQBf9sw4xmtfXrfpY8kRe4IuqWwZNkOAwApiluAZAOzulSg
    W7L9Kj--YN9Q17qon3NbIfN8GHx54N1aGoJttsMgYbAeLQgB3KMdErB>
X-ME-Proxy-Cause: dmFkZTGPONz4nBngXFeyYjopJ8reZ+u10nITkfehySXP7DPBOuJyI3kvK00zDTIITu9GkA
    1NZ3QI5Ge2dsa+VQE1exN5k4sfu/oxcu8Jqn2Ibq5lNMe5nNH7+UYiZJBnyScFsK8Ve2u9
    SkeFfyhKLJ8PANe3vdp/pxGGcjQZ9gPn6SqE6nc6C395kZzMHlxDKmpP4fs22BlzA4+ZUK
    AcQnBb/36G04KCwfp4a7nzZhAwVcdezLQe2bBCUUxFVOXfJjGEid+JklSKY5FW9+36vGGf
    kRzLGL4zx5OkT5qTTY0H2M25Munhz8Ba1/nMfja9Pm99cQydt73mKba7JUw60tscuyaYnv
    UWJZ4IIFC4VyWQAyZKvOfZ4taUl2A9maAgtxi8BhRvJ5TAYZXeQ91TpPK737KU9+57Xiey
    5vUsQI0BX6HgKDakE+MEJ3ZxsZlejL+AohLDT4X2BPj5qd9ut/iCYqwwJCMlxUwJixa4J+
    cjY9HPCiHOnsY9YArY+pQqoyajuJle7/lxay86B+L7HFh/Zp7+8GcxaiOy4zxts6oKnLFt
    gBehjywD2m1t2G2UzfthVmMGK4btu6+5dSqzizChv4Z/p48888ZOvNciYWFnzRoAh6zaLX
    qGZ9oShE56SqhGJAsHB1BUi+GkM3h0v+uX6yTTt9UwfPW/Mbc8MU+YQZ7ojQ
X-ME-Proxy: <xmx:8vQba9PJIEQ2B5KjSnKJ6v3_Zqxt0omui0GE2-C5vuAdFhjz0oJcjQ>
    <xmx:8vQba6uR-dfg4A4MYJyE2luyFdncmq5BbRwsr-IjruHqO3tbv5dGgA>
    <xmx:8vQba7J3ac70WUU9dVRG0xA6XyDoiuzbCRBSmmJVGaR_1oE8cGtCWg>
    <xmx:8vQbawc80vTZzEFzdC_X8noUo984qt8X8LnQijeC4GMjd6fq5O9UEA>
    <xmx:8vQba2IgEFaliMLrre4rQlPa-njA8cMUjOw0l8GZ-awYaWuiWGbLnz8S>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EA39EF80093; Fri, 11 Dec 2026 08:04:46 -0500 (EST)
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
Date: Fri, 11 Dec 2026 14:04:26 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Saurabh Singh Sengar" <ssengar@linux.microsoft.com>
Cc: "Borislav Petkov" <bp@alien8.de>, "Eric Biggers" <ebiggers@kernel.org>,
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
Message-Id: <3bcfc65b-3313-4bce-b95b-845fa777275f@app.fastmail.com>
In-Reply-To: 
 <axvuB7bxqZ+nIfMp@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210205228.GCaxsRDNMBTiH0nrga@fat_crate.local>
 <20261210230426.GB1957487@google.com>
 <20261210232437.GDaxs0teJz2rz796Yc@fat_crate.local>
 <axt+nTj2GWI49arU@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
 <029aeef2-a7dc-4d6b-933b-59d4ec271a89@app.fastmail.com>
 <axvuB7bxqZ+nIfMp@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Subject: Re: [RFC PATCH] lib/crypto, lib/crc: Select optimized code before SMP bringup
 on x86
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, 11 Dec 2026, at 13:35, Saurabh Singh Sengar wrote:
> On Fri, Dec 11, 2026 at 10:35:53AM +0100, Ard Biesheuvel wrote:
>> On Fri, 11 Dec 2026, at 05:39, Saurabh Singh Sengar wrote:
>> > On Thu, Dec 10, 2026 at 03:24:37PM -0800, Borislav Petkov wrote:
>> >> On Thu, Dec 10, 2026 at 11:04:26PM +0000, Eric Biggers wrote:
>> >> > Speeding up boot is valuable, even if it's only by a little bit (and
>> >> > mainly affecting systems with huge number of CPUs).
>> >> 
>> >> I don't mind at all when one is speeding up the boot, as long as it is not
>> >> a hack.
>> >> 
>> >> -- 
>> >> Regards/Gruss,
>> >>     Boris.
>> >> 
>> >> https://people.kernel.org/tglx/notes-about-netiquette
>> >
>> >
>> > Thanks everyone for the feedback. I'll drop this approach.
>> >
>> > Ard, if you post your cpu_features_enabled() work, or convert the
>> > x86 glue along those lines, I'm happy to test it on a 640-vCPU
>> > Hyper-V guest and report the boot time impact.
>> >
>> 
>> I pushed the PoC branch here:
>> https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git/commit/?h=x86-crypto-alternatives
>
> Thanks. I tested all 9 commits on next-20261210 in a 640-vCPU Hyper-V
> guest (AMD EPYC 9965), with the crypto libraries built in.

Thanks.

> I see improvement of 80 ms.
>

How does that compare to your results? Where are the remaining cases?

> I understand this POC is only first draft and we can improve alot further,
> extending this to other crypto initcalls, optmizing more static_call_update.
>

I don't think there is consensus that overhauling how initcalls are organized
is the right approach here. Using CPU features directly is an obvious win, as
it gets rid of some redundancy. Beyond that, we are entering diminishing return
territory and adding substantial complexity for microscopic improvements.

