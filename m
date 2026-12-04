Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373469;
	b=tJyIV9Dk3Z355KhBIQxzlzrRV/Jzh5IPPVy2eqonM7DOSEKFMzmBNBIU6OfAKqptdoxq
	 IP3b637AEhBvSOdDvr5jOVOhgrfCDO8o369fGhhUfskcQBexvkSvgTT1Kyhc+bJMZ6ppM
	 lufS1D8nD9bNCEs8ZJofrhpr0w0qsxSB0myQfLfOdtgOTb5BcV9P0ZRPsp8U7VAAoaSrp
	 iL8fpKfmrWvc91Ods1vPcOd70ml09TmsNogT9s8BCX453OxbuiZYkLKQsOm/NHWdQVNyk
	 0a/qHEANljXiJRuU65y0VJyexxIMXOYkkUmmoxjUpgNFWL5UP5tltxvqKf1pYBreQBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=mrAHseairiSTnn4sa5XzzQdWio7mFE+uL0DB6UIQ3RM=;
	b=fRtpkTTp9zVOSVaS0+tjEQRbCd++sfQM5CZ/qjyAvnXRfe8iPcUHf8PQ2dXJP+blUdNh
	 gGzZIjHw8BgwyB8rI8P2nNIg66ngAqX4IBtnVZSEEcw2I93BEEcrPqOj4adLo+Dxe3ksW
	 S5jTn8O+KT2cxtEOs4noe01aKQ5hUv/B9RboofZpVpx0ppEYqIjeNwGmY/B/5VDkPZXgF
	 rqd4CcVRkq6/1nYp+FMOEglwuPwk+1+d/sahLwQ3kqnP8fel7SLMrKev0E3vWt2IIf95+
	 2VRUFnZprcDUxi9LouEPgrXtfk4LQfhcxjGiqBD/cQ9zH6Au+zHAGix0yh3soGQ8P+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=cUDMheKf;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACA2606A33B
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 08:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ACA2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=cUDMheKf
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so392166f8f.0
        for <linux-crypto@vger.kernel.org>; Fri, 04 Dec 2026 00:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796373466; x=1796978266; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mrAHseairiSTnn4sa5XzzQdWio7mFE+uL0DB6UIQ3RM=;
        b=cUDMheKftrgCyFn7mVy8R6zhBnKrVzmLTUDlC+o1VXMoRGnzbDwpPf7qcEkH2R8xGH
         ujLMQxn4ivd8NwBZMGwYp4oMxulnfUODk1QSVN/9+f+p2f0uaOJnyUeNkrIcRPf0uW5B
         wK6DJQjOF+Qz+nwv07Ar9qQ1nq79atkLMe96pgcJXXmgbF9GCfMJU330k6CYt9WlwHoG
         fi88hCdY0n0osh/GqUn+HRy5pgyOBq/ZqEQqft6nUd+qDuVDCKiORfExjctQT3+wasUW
         muUR/h/q9iYM1GjzcGE5RHCjcq5YzzZVDnG77AYOLhrQo0f/9m8bSwzTBJWcay23nHrS
         Vs0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373466; x=1796978266;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mrAHseairiSTnn4sa5XzzQdWio7mFE+uL0DB6UIQ3RM=;
        b=lcV7EWsfi4LZKN/OjmZ6qD5qYXYnWsxJEahls1p9C7nwd9ah8RmBcsi0pE2rYNfSp2
         eopl75CGAPYB7NGi8BYB1Ve+X5QedZTfQEGXA5pK+q3BBFG5tzBBEqyEbmyhM7YQNax8
         Bj5EjU6pI3rb/nvRivkQOtqwAl7IiveDOsBYM8a6aIOtx8EkEiRuMSBg9k3nsbO8iA8X
         +gQwO7r6LomkQAVbZoFvxPoXTogHEJIN1dAUDgsflbyTiunvxR0FY+70chrqyMO6jniv
         ueVjvgporXYpEJOfkJdA5Cp09PNzsVFi89giY2dX3LFanCOJTRipH5w9HlFPSbA+n1Hd
         2Fzg==
X-Forwarded-Encrypted: i=1; AL+hErHrXHBA2vqjUQ4kOCzBoclglTFxNfbtagA/QpFzSYS0fYl37jcRaSFckEWj2T9b8XqLsV6mOYZqEBgFOPE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AezdzNdFRWYgbRXqIq8RpIxcGGAoVMZwkGap09qfvY4Yuv+4M
	2vjADOQVzhIugoVXT9+cazkbqMkuo//1hQRR4IsyrOiYtpSsgs/5suvXdkok2Ex0wr1tFGu7e1N
	Drfi+rck/LQ==
X-Gm-Gg: AZFdTZfOiUz45EqIsIK8Ax4dqrl0D9l0Yk9dPp0ASLiZMPFbYgNoqdt4AfzmtcmTQJL
	1KsrKK3BkMpuuXHg/NIXMlmhGSSJXlZmFABZ9CDJWdzz4TGh8W8isSD+0N5fh3THf1dNZ+MGqZd
	jXop55/3x5H0xIxR37B2w1lPOn+U3qsDS49hpL8lr3nnImbOMuuwVBQ+FzONjm/ceL4J9XR8pSe
	hQaWA9iBxA3eapjxucjLrkuPVuV9wM/AIegTCMCplkGzYm4yp3cPB5vv8Gr+wZjNHmXpYCQdDuO
	kpiiSohqSRc67aSCE7GMbG9u0pIpBx92kR+Hsz6eGM3Kh+b1Fyq84rGysk9hc+HxGch3jVNLrl/
	GncTiGJHb0opgm370+BXGme18PT2SWQTIPaw8YsCr9J4+zkbEl5qtZHpsB66b8tc438p8eWnpgL
	Y9a72/FIaCp/W39uj8pkJmYsg5WBeeYPDOuNSURZ+dZEKqdV5F3iZ4pPWtvt9XwHRCxOe7JX4z6
	MWz4OfojbBv4hsIDl+E0kyrD0Z4sR4VoCNkfpHdxPfMAJIm1s3wUdP+wfKvhBaneQY8E7ry1UEO
	O2bvG1+og5owaw7xC93I
X-Received: by 2002:a05:6000:2881:b0:4b8:5ccc:eed7 with SMTP id ffacd0b85a97d-4d1eccedf36mr2298458f8f.51.1796373466354;
        Fri, 04 Dec 2026 00:37:46 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3875698f8f.32.2026.12.04.00.37.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:37:45 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/4] crypto: miscellaneous small fixes
Date: Fri, 04 Dec 2026 11:37:36 +0300
Message-Id: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12MTQrCMBBGr1JmbaATpIhXEZFJMrEjkpZJLErp3
 ZvozuX7ft4KmVU4w7lbQXmRLFOqgIcO/EjpzkZCZbC9HdD2R+P1M5fpVlQWoacJ1p+QHEYMEep
 pVo7y/gov1x/nl3uwL83SFo4yG6eU/NiiP19rYdt2yjBG3pgAAAA=
X-Change-ID: 20261204-crypto_trivial-d2c81ab1f1df
To: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Joy Latten <latten@austin.ibm.com>, 
 David Howells <dhowells@redhat.com>, Robbie Harwood <rharwood@redhat.com>, 
 Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-crypto@vger.kernel.org, keyrings@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

These are some small bugs found by an audit at Pereq.  We found a bunch
of other place which didn't implement the RFC correctly or whatever.
But they didn't have a security impact and the code is old and it's not
clear that any users will ever hit them.

However, these are small obvious one liners.  I have tested these with
live reproducers except the patch 3 where just I changed
"smaller > bigger" to "bigger > smaller" in the warning output.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (4):
      crypto: rsassa-pkcs1 - Fix check for no hash prefix
      crypto: ccm - Fix off-by-one in set_msg_len()
      crypto: asymmetric_keys - Fix warning in pefile_strip_sig_wrapper()
      crypto: asymmetric_keys - Print the correct offset in a debug message

 crypto/asymmetric_keys/pkcs7_parser.c  | 2 +-
 crypto/asymmetric_keys/verify_pefile.c | 2 +-
 crypto/ccm.c                           | 2 +-
 crypto/rsassa-pkcs1.c                  | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261204-crypto_trivial-d2c81ab1f1df

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

