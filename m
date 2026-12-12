Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074880;
	b=x9DMDdgbWKcIzdyejpCcSjdTLJH8muHG9Eu9PnbFOHa9evxy9Dn1pNTv8hryYr0t30s3
	 pDWiq7ZJAAbdI7DkUgjYilIUCpVU6nGuppjIMIEVcKAwm66uTWp8mmGw/5wKBGhB0H4NK
	 /nxR5p+XBk+MPf5z+WXXFnl7CXi0qPuriWUS6jZbEWesNP5P0SGoP4ka29XZkq1SICjma
	 nm7qsiOx6Ocp+hfHF/HDvn7yhn6u5cX5Cp/WVHuEj5ancbdrJx6vWUo/EXnqt404geDGm
	 6Dqc12xF+w5w4XbvSRecCIapzLf5SoyoL1/6UI0JAJn5sYt5XtL4s9RDLZZxHGJPVmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:User-Agent:
	 MIME-Version:Content-Type;
	bh=Q0yEq4S/2bwSUoICqKsy0TFoNbxIIFJR3NVPMPB4cUg=;
	b=wnZ5Qr2gYOgrPS8QayQf4BlSagQF0bdcZ46aWWO6hgaLigyHnjYwzzJHyxUkINoVC41M
	 pVUleDczyaVitDVp4tZr7u+uFvxD+BbiPh8geVb3YPKSvghErimTrBdNFJzhr6x1Oev07
	 YwwRdEULLd4OYoY4m/rseC23vnaG/VQseZxqvFok1XmZIfgGjWzqXrMhEcQ2NdCi4D8pe
	 fr+5zfHKOKM+x49oQpht0VXteO+H5E6xOHaN+2d6m9cROgZiPl6zZ2X8XPUNcVv6AF/sn
	 TtJbJuvRYzlpOtUKrbhNH7jBOSspCoN22DQ1vaPIsMWcrfdmeLTgD3/akgkPfyMyM/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=a52f3K8r;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9428606A329
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 11:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9428606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=a52f3K8r
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e9316550d7so313876b3a.2
        for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 03:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1797074878; x=1797679678; darn=vger.kernel.org;
        h=content-type:mime-version:user-agent:message-id:date:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q0yEq4S/2bwSUoICqKsy0TFoNbxIIFJR3NVPMPB4cUg=;
        b=a52f3K8r6fR5d+EagVAJTgOxXYA75NRa9jdrXwq+n9F57bYJ7kIa9tT8SebsJY5V6k
         DpQq3cRrs3qjaT+VLT8XbKwkj2B9gw9OVJACVUUGpgTCLyTFHM8OvFNYJUfkyjDpIFa2
         xrnpR59FQlLY7bYfFaw3eaOSfKZ4yPpvxzPK9vsGgeHgpRmq6t0crA3BOxmYSLECggew
         0DtASdlOcVOGsK7hP+bfdCCluOt5ISV4OfeefsxcJeVcpWLQVhDo6aDCnKdcusbsP+Rt
         UKJ4iNshKCWldcK1G2BBrtqSNb/eSZt+lCsMbvw/9LESxoiqlxdktTT2cUqFHveZikf+
         Gc7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074878; x=1797679678;
        h=content-type:mime-version:user-agent:message-id:date:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Q0yEq4S/2bwSUoICqKsy0TFoNbxIIFJR3NVPMPB4cUg=;
        b=HU+8WliLoXfasviTsWNaH6lTvQ4ENye+aGyJk0hKLd88tstpEb5275LKPKatlJaLfs
         lLKMCkkfwjLYdky7qkWAENSDSZD56vAYJrZ5d4CuUcawnk5Qzlcz2df8xrREWEQ+a79q
         QwRjPfGycM/AzhFTOq+Qmi4fUBLOWosLgOkHI3O5DLgl3A80DLM6u/I/gPplfRLvZ/mE
         Srjodk0Agq25EGEPcuVXFbTirTIzLp3mvTB+BBWfg4KmKlIFQeopTF5FgLvmsjad1sg5
         A4kR7JBzTCHxIP0rTUuoTGl+5JUMPRDAcu7YGm5gO3xEuoWtZIwMxmQaJsx5dEH0aOLy
         AKKQ==
X-Forwarded-Encrypted: i=1; AL+hErGo58Vf28XN03jF//zLJSttaGo8JPgOLBneZqq7Jp0ZLikOHTEcrs7D/oQCiQzEp642F6EQeFteZ807VwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFx4hNxSa7l/1p609cz+BYG8q/l0gKUtn+nSXFIlhP3mhwbysZU
	FxKUJH4SjI3SON0OpHc9YhwBZbfdrct4VuJVMPxWcXLK8D3SaQY7pBXW/HSnO0CZXA==
X-Gm-Gg: AZFdTZevhSn3NvHALQiqAdfqPamBJ3vqfT4nJZ5UwT0ZcuQ4iEOQHmhYjMs1tTOJkqT
	B9BBzaUP2bfnwxgc5CvvvLKWRGQJy2uaxWUEmb0lkSgKkOSdtizLk6OdlA90ZLQxa9+gw5jXsQd
	s+Kzd/xnYtAkcpcNp4YhQtQMHQ3itP+iF3/Q2R179jUByoChMXk4ee6m3+4IY0h9iEilaXSGjkt
	La4yC+AOwUlB8Iztkq8ut384FfAgS3WhVRQSa1UL7IYP2jdmDUsjdt2u9cVD+3rI/sn/8EO8qyi
	xgkxd108Y00V+NMV72i87Pvfp9BRWXxItsUwqDrteJdlwWxU0Qmyfx+E+jp/C747uDkj4inEKcR
	7AcH2jBhQfZ6JFLpqy1mlWGrsGElLrnAHZ7eclRN1wCfuMPBOhcCtqRxI4JCss2q9UqHMBL5vac
	xBXEWpPuMIUUIlK+PHf1SToOedLJ1vs1Q8BF9gukBawVUB+aSHM6wrL1c0ADly0vjfnEcTXW2gy
	vK+Ih4JdEvHHx6/X9TLW/K8VJRxZJFReH/HaWiJhSRq+6nCnsHOrtqyTyfHApCE/2ude1jN0MYG
	nUqTbu5I5AGGWdwkzPzERJtER4aNeDQ=
X-Received: by 2002:a05:6a00:2e82:b0:8e2:273d:5762 with SMTP id d2e1a72fcca58-8e9e40ce7f8mr520680b3a.0.1797074877927;
        Sat, 12 Dec 2026 03:27:57 -0800 (PST)
Received: from fedorapc ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2ec5sm83832b3a.17.2026.12.12.03.27.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:27:57 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
To: sashiko-reviews@lists.linux.dev
Cc: "Ayush Singh" <ayush@beagleboard.org>,  "Jason Kridner"
 <jkridner@beagleboard.org>,  robertcnelson@gmail.com,  "Johan Hovold"
 <johan@kernel.org>,  "Alex Elder" <elder@kernel.org>,  "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>,  "Miguel Ojeda"
 <ojeda@kernel.org>,  "Boqun Feng" <boqun@kernel.org>,  "Gary Guo"
 <gary@garyguo.net>,  =?utf-8?Q?Bj=C3=B6rn?= Roy Baron
 <bjorn3_gh@protonmail.com>,  "Benno
 Lossin" <lossin@kernel.org>,  "Andreas Hindborg" <a.hindborg@kernel.org>,
  "Alice Ryhl" <aliceryhl@google.com>,  "Trevor Gross" <tmgross@umich.edu>,
  "Danilo Krummrich" <dakr@kernel.org>,  "Daniel Almeida"
 <daniel.almeida@collabora.com>,  "Tamir Duberstein" <tamird@kernel.org>,
  "Alexandre Courbot" <acourbot@nvidia.com>,  Onur =?utf-8?Q?=C3=96zkan?=
 <work@onurozkan.dev>,  "Eric Biggers" <ebiggers@kernel.org>,  "Ard
 Biesheuvel" <ardb@kernel.org>,  "Ayush Singh" <ayush@beagleboard.com>,
  "Rob Herring" <robh@kernel.org>,  "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>,  "Conor Dooley" <conor+dt@kernel.org>,  "Lorenzo
 Stoakes" <ljs@kernel.org>,  "Vlastimil Babka" <vbabka@kernel.org>,  "Liam
 R. Howlett" <liam@infradead.org>,  "Uladzislau Rezki" <urezki@gmail.com>,
  "Markus Probst" <markus.probst@posteo.de>,  linux-crypto@vger.kernel.org,
  devicetree@vger.kernel.org
Subject: Re: [PATCH v6 1/9] greybus: operation: keep request active across
 message_send
In-Reply-To: <sashiko-outbox-249644@kernel.org>
References: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
	<20261204-gb-uart-transport-v6-1-668b333ae71d@beagleboard.org>
	<sashiko-outbox-249644@kernel.org>
Date: Sat, 12 Dec 2026 16:57:46 +0530
Message-ID: <87y09u4u31.fsf@beagleboard.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

sashiko-bot@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] greybus: double put on gb_message_send() error races with
>   cancellation
> - [Medium] greybus: gb_operation_cancel() skips gb_message_cancel() on
>   set result
> - [Medium] greybus: commit message and greybus_message_sent() comment
>   are stale
> - [Low] greybus: commit message is missing Fixes trailer for teardown
>   bug fix
> - [Low] greybus: open-coded connection->lock in
>   gb_operation_request_send()
> - [Low] greybus: missing Fixes trailer for teardown active-count race
>   fix
> --
>
> commit 2a2ce0ef899bb0644246f2ca7d0a08a37a9ea029
> Author: Ayush Singh <ayush@beagleboard.org>
>
>> greybus: operation: keep request active across message_send
>>
>> gb_operation_request_send() takes a single active count, and completion
>> drops it. This would be fine normally, but in case of cancellation (in
>> gb_softsvc context, this would happen in module_removed), completion
>> (gb_operation_work), can drop the active count, while message_send is
>> running.
>> The core does call message_cancel before dropping the active count,
>> but in most normal circumstances, cancelling an operation that is
>> already writing over a protocol (UART) is not really possible. So we
>> are only left with making the core wait for the said write to complete
>> instead of making active count 0 while message_send is in progress.
>> The patch takes a second reference and active count before the send
>> and drop them once it returns. If the connection starts tearing down
>> between the two calls, return 0 and let the cancel complete the
>> operation.
>> Since it took at least me a while to truely understand what the initial
>> sashiko-bot report meant, here is an example:
>>        Thread A                     Thread B + worker                  active
>>        ------------------------     ------------------------------     ------
>>   1    get_active()                                                      1
>>   2    gb_message_send()
>>   3      GbNode::write() ...
>>   4      ... blocked                state = DISCONNECTING
>>   5      ... blocked                gb_operation_cancel()
>>   6      ... blocked                  result_set(-ESHUTDOWN)
>>   7      ... blocked                  queue_work(completion)
>>   8      ... blocked                  wait_event(!active)  [sleeps]
>>   9      ... blocked                [worker] gb_operation_work()
>>  10      ... blocked                [worker]   put_active()   [:292]     0
>>  11      ... blocked                  wait_event wakes, returns       <- too early
>>  12      ... blocked                gb_module_del() returns
>>  13      ... blocked                [softsvc] Module::drop finishes
>>  14      ... blocked                serdev port closed, unbind done   <- bad
>>  15      write() returns
>>  16    return to caller
>>
>> This patch simply takes an extra active count when calling
>> gb_message_send. in core. It also treats both requests and response
>> the same, i.e. clear an active count when gb_message_sent() is
>> called. Earlier, this was only being done for responses.
>>
>> Signed-off-by: Ayush Singh <ayush@beagleboard.org>
>
> [Severity: Medium]
> Does the third paragraph of the commit message match the actual code?
>
> It says the patch drops the second reference and active count once
> gb_message_send() returns and returns 0 if the connection starts tearing down
> between the two calls.  The implementation instead acquires both active counts
> atomically under one connection->lock via __gb_operation_get_active() and
> drops the second count in greybus_message_sent(), which runs asynchronously
> for drivers such as es2.
>
> The final paragraph also misspells greybus_message_sent() as gb_message_sent()
> and has a stray period in "gb_message_send. in core.".  In addition, the
> comment in greybus_message_sent() keeps the obsolete response-only paragraph
> directly above the new unified description.
>
> [Severity: Low]
> This fixes a connection teardown active-count race introduced when
> per-connection active-operation tracking was added.  Should this include:
>
>   Fixes: 008974cb528d ("greybus: operation: fix connection tear down")
>
>> diff --git a/drivers/greybus/operation.c b/drivers/greybus/operation.c
>> index 7e12ffb2dd60d..a9eada39ec793 100644
>> --- a/drivers/greybus/operation.c
>> +++ b/drivers/greybus/operation.c
>
> [ ... ]
>
>> @@ -758,11 +772,17 @@ int gb_operation_request_send(struct gb_operation *operation,
>>  	gb_operation_result_set(operation, -EINPROGRESS);
>>  
>>  	/*
>> -	 * Get an extra reference on the operation. It'll be dropped when the
>> -	 * operation completes.
>> +	 * Take two references and active counts. One is dropped when the
>> +	 * operation completes, the other when the host driver is done with the
>> +	 * request, so that cancelling the operation waits for both. Take both
>> +	 * counts under one lock, so the operation can't be cancelled in between.
>>  	 */
>>  	gb_operation_get(operation);
>> -	ret = gb_operation_get_active(operation);
>> +	gb_operation_get(operation);
>> +
>> +	spin_lock_irqsave(&connection->lock, flags);
>> +	ret = __gb_operation_get_active(operation, 2);
>> +	spin_unlock_irqrestore(&connection->lock, flags);
>>  	if (ret)
>>  		goto err_put;
>
> [Severity: Low]
> This isn't a bug, but __gb_operation_get_active() is only called from
> gb_operation_get_active() and here, and no other work is done under
> connection->lock.  Having a locked helper take the count argument would avoid
> open-coding spin_lock_irqsave()/spin_unlock_irqrestore() in
> gb_operation_request_send().
>
> [ ... ]
>
>> @@ -779,8 +799,10 @@ int gb_operation_request_send(struct gb_operation *operation,
>>  
>>  err_put_active:
>>  	gb_operation_put_active(operation);
>> +	gb_operation_put_active(operation);
>>  err_put:
>>  	gb_operation_put(operation);
>> +	gb_operation_put(operation);
>>  
>>  	return ret;
>>  }
>
> [Severity: High]
> Can err_put_active underflow operation->active and double-put operation if
> gb_operation_cancel() runs while a failing gb_message_send() is in progress?
>
> While gb_message_send() is sleeping (for example in hdlc_tx_frames() in
> drivers/greybus/gb-beagleplay.c before returning an error), connection
> teardown can cancel the operation and queue gb_operation_work():
>
> CPU0                      CPU1                        kworker
> gb_operation_request_send()
>   __gb_operation_get_active(..., 2)
>   gb_message_send()
>                             gb_operation_cancel()
>                               result_set(-ESHUTDOWN)
>                               queue_work(&op->work)
>                               wait_event(!is_active)
>                                                       gb_operation_work()
>                                                         op->callback(op)
>                                                         put_active() [2->1]
>                                                         put()
>   /* returns error */
>   err_put_active:
>     put_active() [1->0]
>     put_active() [0->-1]  <-- active underflow
>     put()
>     put()                 <-- extra put / use-after-free
>
> Because gb_operation_is_active() converts signed int operation->active to
> bool, -1 stays true permanently and gb_operation_cancel() hangs in
> wait_event() while holding connection->mutex.  The extra gb_operation_put()
> causes a use-after-free on operation, and returning non-zero after
> operation->callback() has already run causes async callers such as
> gb_loopback_async_operation() to double free op_async and underflow
> outstanding_operations.
>
> Even if cancellation does not race during gb_message_send(), calling
> gb_operation_put_active() twice in separate lock sections leaves operation on
> connection->operations with active == 1 in between.  If gb_operation_work()
> runs after err_put_active instead of before, operation can also be freed while
> operation->work is still queued.
>
> On gb_message_send() failure, calling gb_operation_result_set(operation, ret)
> can arbitrate completion ownership: if it returns true, drop both active
> counts under one connection->lock and both krefs and return ret; otherwise
> drop only the host driver's active count and kref and return 0.
>
> [ ... ]
>
>> @@ -892,15 +917,15 @@ void greybus_message_sent(struct gb_host_device *hd,
>>  				"%s: error sending response 0x%02x: %d\n",
>>  				connection->name, operation->type, status);
>>  		}
>> -
>> -		gb_operation_put_active(operation);
>> -		gb_operation_put(operation);
>>  	} else if (status || gb_operation_is_unidirectional(operation)) {
>>  		if (gb_operation_result_set(operation, status)) {
>>  			queue_work(gb_operation_completion_wq,
>>  				   &operation->work);
>>  		}
>>  	}
>> +
>> +	gb_operation_put_active(operation);
>> +	gb_operation_put(operation);
>>  }
>
> [Severity: Medium]
> Now that greybus_message_sent() drops the second active count for outgoing
> requests, can gb_operation_cancel() hang if operation->errno was already set
> before teardown?
>
> With an async host driver such as es2, if gb_connection_recv_response() sets a
> non-ETIMEDOUT result before the bulk-OUT URB completes, gb_operation_work()
> does not cancel the request message and drops operation->active from 2 to 1.
> A subsequent gb_operation_cancel() then skips gb_message_cancel():
>
> drivers/greybus/operation.c:gb_operation_cancel() {
> 	...
> 	if (gb_operation_result_set(operation, errno)) {
> 		gb_message_cancel(operation->request);
> 		queue_work(gb_operation_completion_wq, &operation->work);
> 	}
> 	trace_gb_message_cancel_outgoing(operation->request);
>
> 	atomic_inc(&operation->waiters);
> 	wait_event(gb_operation_cancellation_queue,
> 		   !gb_operation_is_active(operation));
> 	...
> }
>
> If the bulk-OUT URB is stalled, greybus_message_sent() never runs and
> teardown blocks indefinitely in wait_event() while holding connection->mutex,
> unlike gb_operation_cancel_incoming() which cancels the message even when
> gb_operation_result_set() returns false.

Hello everyone,

I feel like my current approach is at a standstill in trying to fix the
problems sashiko-bot is flagging regarding race between cancel and
message_send. So I would welcome suggestions from other people on how to
tackle this.

Also, as is visible in my Rust abstractions, I have basically removed
message_cancel. This is because I could not come up with a nice way to
model how to deal with greybus message that can be invalidated from
multiple locations (so Rust side can have an invalid pointer). I basically
settled on only having the message alive in message_send callback.

Maybe I need to start with revamping the greybus core itself instead of
trying to put bandages on whatever sashiko-bot is flagging.

Best Regards,
Ayush Singh

-- 
BeagleBoard.org Foundation
https://www.beagleboard.org
