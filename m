Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822509;
	b=DFRiRdciVix3P/ZmL9/vweoMKvVgZMXLUTAROSomQpj2yTxZ0LVVUt7sLa0cQz262gzz
	 lwlBACp2SEDzZ++Id7X9zmYigJPaEDdZifDxL7owLq7ulpNatkygVO8CrC7FgsaAEj3k8
	 nV7KZuvHKiroxk2WWn9f9L3hzsZSkabume6foSvk4HS/IJm2pZ2C1M9f6y/5aRfm+X+4l
	 JRCUZi27LrBtzoWfW+yu1uDQ3tSCavRD1yUXpBQTzC/eCKYnwpHCQXHhhJIDuePuInWxj
	 Mgx6WdewnE7jDnDBtLroZx3DeHCVJrda1WUbDAH7FvzVK8iI7wPB6PF+ZDZYgbmgu/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cntbbmF9YQSEkeVQ4EgWVBHxbLDVI6o5NHhWC0VF5U8=;
	b=ksXduAp/47T+HMWw1EL2NR4zoaoBqBytvVI6Tedui6lsrG9r4OISrd7BIIed5vGwL2G8
	 tj2HchFrDkY7g+aZnIPXjvMhyFCiRjxa5JAz6DEHjr9ehh+5fb2I8NSCfuzk8Mr+7CTIa
	 xeUONxeXxOTr0z7oavsVe9bTzbRVqE8+mTNiF+4BrrtzDO5XURaAE3BBEeWzizKwyHZfx
	 F7mPhI0/21JxU7nH1FSf44O8tF4MeVGsHHvrTF2mNxNq8iuUDYTfQtNeQSbdA35SMbDHp
	 tAXCM1O03FjiB5UCPhI+jC68shDE5zu4lzb5RKgXaxAgb68chG0W6NWMQrH68UnT8Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0u5nvZy;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C304606A686
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 03:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C304606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0u5nvZy
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b7e7436bbeso26838607b3.2
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 19:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822508; x=1798427308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cntbbmF9YQSEkeVQ4EgWVBHxbLDVI6o5NHhWC0VF5U8=;
        b=U0u5nvZyqifGneJFm56m3Abwbk6K4w/y5wdYzuazAs3Fc2QbFTNVoRH67WkZpHRrHo
         sXLjIYROeC/xnDegwNsy4Fuh7ei9sbSBOPiASvZsWDJkgKp900M3pVwCdaJKSqAC6nL2
         Fnynsuu9QyqEET5F6d4am1Z1H79g1Yx/M/J4chH/wqE/ECoownRGo4ux5N489pbnI21J
         Y1awtmf9JVikz7o0mZFuWPs5W76WVFUXu7QsG7c3ZaIQaiV34nubVktRwdQmBfxt1BLX
         hKNMCBEPTi1A+AWurKg4bx5c4QSlNs1EIuhlShfzDpfGVKYkONcwf1Qoq0TOZ+PBDkc2
         +O/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822508; x=1798427308;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cntbbmF9YQSEkeVQ4EgWVBHxbLDVI6o5NHhWC0VF5U8=;
        b=cfZ+OuAQGgv3Ef6EI5cFBKjDm70dpB8VLTPc93tMz52LEl7LnbM1Wdahg202w7x3h6
         ZUJgbmdVC7MBw+TcRXZuYSwW2vzmbgx+O/kc5Uq+lgkRK7UHgLgHpEPfGS2XFZyLDEbR
         3hooLqhE/kGKYnXd1ANjfXiZkeZUDPW8bR3xnvFadaLTRjbO7CJqG9qJp7HoYD0woV8P
         45cw3pc1Wm3ZfS0/zpcy5as9lLEHgcUE3ilvik+HMm7/6WswjkP2f5gheSbsBJg18dNF
         C0MoioUFwjvBwTsStgup1XPB2aMH2h/CUFRx7RfUGKK6uIY56AlBauWd3UMM58Xg3Oj/
         9y/A==
X-Forwarded-Encrypted: i=1; AL+hErFOfChX3HyAe6l0Gn8XIiNkxwuz4j9CBTezbBL/bBOtYctAirJNzQ2UnnIm+fR9JtLkc636iXzSi9W9YgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzHF6jYSnD0mRrj+bXDkP6TVcwzWzVeMQLx4dwzRNpBswu/ocT
	K+/r4hLbBYAHSefhXBnF81fJVRBghPqjRtl3V2lk7f4Qr9W0bRgSKJh6VSyWaQYT
X-Gm-Gg: AZFdTZd0rfOZhH03l21Alis7sx39BZpncBMpKwpNgJB5ekTCX8b7DhbyWFOcChtsLqb
	MK7awxLRvxSgRK4OXydDKzmz7DU/HPve9NUsmS+kIXK7IThMevGHFyjggd2OLC9L8FRbGnfyPze
	PUbfS1GV5hxxGVNMbBntUNsqJDhCHIxJXs1WY0bFxAl673m6ZAnsS5BSPlZxoJ0oi67E0I57RXi
	YMdEiEGgB9di2NQrbs3rvfi0q1dk3dMtO4R0snXwg/TalqnlAykzAhYfQ4fzHa8wULsRr/mzujM
	OBJ6bvDJyB86yKXkmcR1wBcMzskU2JAEt2sGU8qQvnBx9O3hP2zI7F2/T4Uz865uefBcR6GZWEG
	s3DxcPm5c+h+GLq8tO2Kv1kw102CEbubknuSBliAPK55D9WyDaJHvp7hvSUcayMjB0+HRGBxq3B
	z3XQiIcYNFhsZ8hnuJyRkxoMkle7O38NqX+EWAbvZ/tyrIs0uz0n6yBS1ZykaSX8XHGvGFjXYr5
	jMcRz6eU4eBDBKBhmXRXkeTMC5igU/f4+ahFZCGXq0kde+E8Uz9t8NgdUtFY5XtSObRKAI/Xcjl
	MUS4P/xaoDeiSh0lslbe8fniUxqaFzKPHK0a6N/RKgaaQw+jtpPh9aHRo9SZQfYRfDEYgQb2/wj
	z1gBiGDQEn4me0koGvAX+8nb0+Fs=
X-Received: by 2002:a05:690c:4005:b0:8b8:ff13:dd with SMTP id 00721157ae682-8b8ff13045fmr4271237b3.75.1797822508223;
        Sun, 20 Dec 2026 19:08:28 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c522sm28532297b3.14.2026.12.20.19.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:27 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Xin Zeng <xin.zeng@intel.com>
Subject: [PATCH 0/5] crypto: qat - fixes for the live migration import parser
Date: Mon, 21 Dec 2026 03:08:21 +0000
Message-ID: <20261221030826.2625330-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

adf_mstate_mgr_init_from_remote() and the GEN4 VF loaders trust sizes in
the remote live migration state in five places. The state is written to
the VFIO migration file descriptor of the destination VF by the process
that holds the VF's VFIO device (root, or a VMM given the device). Its
content comes from the source host, and nothing in the format shows that
a QAT driver produced it.

Patch 1 needs no debug option: a short "mregs" section makes
adf_bank_state_restore() read past the section, and past the state
buffer if the section is last, and write the values to the ring CSRs of
the bank. Patches 2 and 3 check the preamble size and length. Patch 4
stops a debug hex dump at the preamble and relies on patch 2. Patch 5
keeps a setup that failed the compatibility check from counting as
accepted. I did not find an out-of-bounds write on the import side.

The series applies to cryptodev-2.6 master (b4ad2021a7c1) as it is, and
also on top of Michael Bommarito's "crypto: qat - validate migration
section header is in bounds" [1], which bounds the section headers in
adf_mstate_sect_validate(). It does not depend on [1] and does not
replace it; [1] is not merged and the patch tracker shows it as
deferred. Reads past the buffer remain that this series does not fix:
the one [1] fixes; a debug message in adf_mstate_sect_validate() that
prints a section name from past the buffer, whose fix changes the
function [1] changes and is held back; and adf_mstate_sect_lookup(),
which reads past the buffer when a section size changes after
validation (seen only in a test that changes the size itself). The
debug-message fix and more KUnit cases can follow on top of [1], or
reworked to stand alone; please say which you prefer.

Testing performed:

  - KUnit under KASAN in a QEMU x86_64 guest, on cryptodev-2.6 master
    (b4ad2021a7c1) without and with the five patches, nothing else
    applied;
  - with and without dynamic debug for adf_mstate_mgr.c;
  - each of the five cases fails before and passes after with no KASAN
    report (patch 4's only with dynamic debug); valid streams load on
    both; three cases for the reads above fail on both;
  - W=1 build of both touched objects at every commit, no warnings;
  - not run on QAT hardware or through the VFIO ioctl and write() path.

The test code (the KUnit suite from the second patch of [1], more cases
and a local harness) and the logs are available on request.

These findings were researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the series and
take responsibility for it.

[1] https://lore.kernel.org/r/20260614130619.2519534-1-michael.bommarito@gmail.com

James Widner (5):
  crypto: qat - check the size of the ring bank state on import
  crypto: qat - reject a migration state too short for a preamble
  crypto: qat - reject a migration preamble length below the header size
  crypto: qat - do not dump past the migration preamble
  crypto: qat - record the remote setup size only after it is validated

 drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c | 11 +++++++++--
 drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c  |  9 ++++++++-
 2 files changed, 17 insertions(+), 3 deletions(-)


base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
-- 
2.43.0

